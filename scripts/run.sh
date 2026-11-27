#!/bin/bash
# Run one agent task in an isolated directory.
# usage: run.sh <tool:claude|codex> <skill:yes|no> <task> <n> [model]
#   task: a file name under prompts/ without .txt (postal-en, postal-ja, wrap-ja)
#   model: optional model name (defaults to sonnet for claude, gpt-6-luna for codex;
#          when set, its short name is added to <id>, e.g. claude-opus-yes-wrap-ja-1)
# Output: ${WORK}/runs/<id>/index.html, logs in ${WORK}/out/<id>.*
# Claude: only project settings (no user CLAUDE.md, memory, or user skills).
# Codex: HOME pointing to a directory that holds only auth.json.
set -u
if [ "$#" -lt 4 ]; then
	echo "usage: $0 <claude|codex> <yes|no> <task> <n> [model]" >&2
	exit 2
fi
here=$(cd "$(dirname "$0")/.." && pwd)
WORK="${WORK:-${here}/work}"
tool=$1 skill=$2 task=$3 n=$4 model="${5:-}"
if [ -n "${model}" ]; then
	case "${model}" in
	gpt-*-sol) tag=sol ;;
	gpt-*-terra) tag=terra ;;
	*) tag="${model}" ;;
	esac
	id="${tool}-${tag}-${skill}-${task}-${n}"
else
	id="${tool}-${skill}-${task}-${n}"
fi
dir="${WORK}/runs/${id}"
rm -rf "${dir}"
mkdir -p "${dir}" "${WORK}/out"
if [ "${skill}" = yes ]; then
	cp -R "${WORK}/template/." "${dir}/"
else
	(cd "${dir}" && git init -q)
fi
prompt_file="${here}/prompts/${task}.txt"
[ -f "${prompt_file}" ] || { echo "unknown task: ${task}" >&2; exit 2; }
prompt=$(cat "${prompt_file}")
export DISABLE_TELEMETRY=1
# Drop parent Claude Code session variables when invoked from inside a session.
while IFS='=' read -r var _; do
	case "${var}" in
	CLAUDECODE | CLAUDE_CODE_* | CLAUDE_EFFORT | CLAUDE_PID) unset "${var}" ;;
	esac
done < <(env)
cd "${dir}" || exit 1
case "${tool}" in
claude)
	NPM_CONFIG_CACHE="${dir}/.npm-cache" \
		timeout 900 claude -p --model "${model:-sonnet}" \
		--setting-sources project --strict-mcp-config --no-session-persistence \
		--permission-mode acceptEdits \
		--allowedTools "Bash(npx -y modern-web-guidance@latest:*)" "Read" "Write" "Edit" "Skill" \
		--output-format stream-json --verbose \
		"${prompt}" < /dev/null > "${WORK}/out/${id}.json" 2> "${WORK}/out/${id}.err"
	;;
codex)
	h="${WORK}/codex-home"
	# stdin must be closed or codex exec waits for more input
	NPM_CONFIG_CACHE="${dir}/.npm-cache" HOME="${h}" CODEX_HOME="${h}/.codex" \
		timeout 900 codex exec -m "${model:-gpt-6-luna}" --skip-git-repo-check --ephemeral \
		--sandbox workspace-write -c sandbox_workspace_write.network_access=true \
		--json "${prompt}" < /dev/null > "${WORK}/out/${id}.jsonl" 2> "${WORK}/out/${id}.err"
	;;
*)
	echo "unknown tool: ${tool}" >&2
	exit 2
	;;
esac
echo "${id} rc=$?"
