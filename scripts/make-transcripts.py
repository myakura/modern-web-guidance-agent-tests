"""Turn raw agent logs into short Markdown transcripts without local paths.

usage: python3 -I scripts/make-transcripts.py <logs-dir> <out-dir>

Reads <id>.json (Claude Code stream-json) and <id>.jsonl (Codex --json).
Keeps the tool calls, the guide IDs the agent retrieved, and the agent's messages.
Drops tool output (guide text, file listings) and the system init event.
Absolute paths are rewritten: the run directory becomes ".", the OS temp
directory becomes "$TMPDIR", anything else under /Users or /private becomes
"<local path>".
"""

import json
import re
import sys
from pathlib import Path

MAX_COMMAND = 600

RUN_DIR = re.compile(r"/(?:(?:private/)?tmp|Users)(?:/[^\s\"')`\]]*?)?/runs/[^/\s\"')`\]]+")
TMP_DIR = re.compile("/" + r"var/folders/[^\s\"')`\]]+/T")
OTHER = re.compile(r"/(?:Users|private)/[^\s\"')`\]]+")


def scrub(text: str) -> str:
	text = RUN_DIR.sub(".", text)
	text = TMP_DIR.sub("$TMPDIR", text)
	return OTHER.sub("<local path>", text)


def clip(text: str) -> str:
	if len(text) <= MAX_COMMAND:
		return text
	return f"{text[:MAX_COMMAND]}\n... ({len(text) - MAX_COMMAND} more characters omitted)"


def fence(text: str) -> str:
	return f"```\n{text}\n```"


def claude(lines):
	out, header = [], {}
	for event in lines:
		if event.get("type") == "system" and event.get("subtype") == "init":
			header = {"Tool": f"Claude Code {event['claude_code_version']}", "Model": event["model"]}
		elif event.get("type") == "assistant":
			for part in event["message"].get("content", []):
				if part.get("type") == "text" and part["text"].strip():
					out.append(("message", part["text"]))
				elif part.get("type") == "tool_use":
					name, args = part["name"], part["input"]
					if name == "Bash":
						out.append(("Bash", fence(clip(args["command"]))))
					elif name == "Skill":
						out.append(("Skill", f"`{args.get('skill')}`: {args.get('args', '')}"))
					elif name in ("Write", "Edit"):
						out.append((name, f"`{scrub(args['file_path'])}` (content omitted)"))
					elif name == "Read":
						extra = f" from line {args['offset']}" if "offset" in args else ""
						out.append(("Read", f"`{scrub(args['file_path'])}`{extra}"))
					else:
						out.append((name, fence(clip(json.dumps(args, ensure_ascii=False)))))
		elif event.get("type") == "result":
			header["Turns"] = str(event.get("num_turns"))
			header["Duration"] = f"{event.get('duration_ms', 0) / 1000:.0f} s"
	return header, out


def codex(lines):
	out = []
	for event in lines:
		if event.get("type") != "item.completed":
			continue
		item = event["item"]
		if item["type"] == "agent_message":
			out.append(("message", item["text"]))
		elif item["type"] == "command_execution":
			out.append(("Shell", fence(clip(item["command"]))))
		elif item["type"] == "file_change":
			paths = ", ".join(f"`{c['path']}` ({c['kind']})" for c in item["changes"])
			out.append(("File change", paths))
		elif item["type"] == "error":
			out.append(("Error", item["message"]))
	# codex --json does not report the tool version or the resolved model
	return {"Tool": "Codex CLI 0.166.0"}, out


CODEX_RUNS = [
	("codex-sol-", "Codex CLI 0.172.0", "gpt-6.2-sol (requested with -m; the log does not show the resolved model)"),
	("codex-terra-", "Codex CLI 0.172.0", "gpt-6.1-terra (requested with -m; the log does not show the resolved model)"),
	("codex-", "Codex CLI 0.166.0", "gpt-6-luna (requested with -m; the log does not show the resolved model)"),
	("oss-qwen3.6-35b-a3b-", "Codex CLI 0.166.0", "qwen/qwen3.6-35b-a3b served by LM Studio 0.4.28+2 (--oss --local-provider lmstudio)"),
]


def retrieved(steps):
	ids = set()
	for kind, body in steps:
		if kind in ("Bash", "Shell"):
			for m in re.finditer(r"modern-web-guidance@latest retrieve \W{0,4}([a-z0-9,_-]+)", body):
				ids.update(m.group(1).split(","))
	return sorted(ids)


def main(logs: Path, dest: Path):
	dest.mkdir(parents=True, exist_ok=True)
	for log in sorted([*logs.glob("*.json"), *logs.glob("*.jsonl")]):
		run_id = log.stem
		events = [json.loads(line) for line in log.read_text().splitlines() if line.strip()]
		header, steps = (claude if log.suffix == ".json" else codex)(events)
		for prefix, tool, model in CODEX_RUNS:
			if log.suffix == ".jsonl" and run_id.startswith(prefix):
				header["Tool"] = tool
				header["Model"] = model
				break
		task = re.search(r"-((?:postal|wrap)-(?:en|ja))-\d+$", run_id)
		doc = [f"# {run_id}", ""]
		for key, value in header.items():
			doc.append(f"* {key}: {value}")
		if task:
			doc.append(f"* Prompt: [prompts/{task.group(1)}.txt](../prompts/{task.group(1)}.txt)")
		doc.append(f"* Output: [runs/{run_id}/index.html](../runs/{run_id}/index.html)")
		doc.append(f"* Retrieved guides: {', '.join(f'`{i}`' for i in retrieved(steps)) or 'none'}")
		doc += ["", "## Steps", ""]
		for n, (kind, body) in enumerate(steps, 1):
			doc += [f"### {n}. {kind}", "", scrub(body), ""]
		(dest / f"{run_id}.md").write_text("\n".join(doc).rstrip() + "\n")


if __name__ == "__main__":
	main(Path(sys.argv[1]), Path(sys.argv[2]))
