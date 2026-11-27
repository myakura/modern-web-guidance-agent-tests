# modern-web-guidance agent tests

I ran coding agents with the [modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance-src) skill installed and kept what they wrote. Each test answers a question raised on that project's issue tracker.

* [Agents and the `pattern="\d{5}"` example in the forms guide](findings/postal-3280.md) answers [#3280](https://github.com/GoogleChrome/modern-web-guidance-src/issues/3280).
* [Agents and `text-wrap: balance` on Japanese headings](findings/wrap-3411.md) answers [#3411](https://github.com/GoogleChrome/modern-web-guidance-src/issues/3411).


## Contents

* `findings/` has one page per question, with the conditions and the results.
* `prompts/` has the prompt for each task. The agents received it unchanged.
* `runs/<id>/index.html` is the file each agent wrote. I did not edit these files.
* `transcripts/<id>.md` lists the tool calls and messages of each run. `scripts/make-transcripts.py` generates them from the raw logs.
* `screenshots/` and `measurements/` hold headless Chrome renders and heading line-break measurements for tasks that test visual layout.
* `scripts/` has the scripts that ran the agents, rendered their pages, and summarized their output.

A run ID has the form `<agent>-<guide>-<task>-<n>`. `<guide>` is `yes` when the skill was installed in the project, `no` when it was not, and `eperm` when the skill was installed but an npm cache permission error prevented `npx` from retrieving any guide. When multiple models were tested with the same CLI, `<agent>` includes the short model name (such as `claude-opus` or `codex-terra`). IDs for local-model runs start with `oss-` for Codex `--oss` or `bionic-` for Bionic.


## Transcripts instead of raw logs

The raw logs contain absolute paths on my machine, session IDs, and the full text of every guide the agent retrieved. The transcripts keep the commands each agent ran, the guides it retrieved, and its messages.

`scripts/make-transcripts.py` rewrites paths as it goes. The run directory becomes `.`, the OS temp directory becomes `$TMPDIR`, and any other path becomes `<local path>`. It also cuts commands longer than 600 characters.

Bionic runs have no transcript, because Bionic has only a GUI and I typed the prompts by hand.


## Keeping my own settings out

If an agent loads my rules, memory, or skills, I can't tell whether an output came from the guide or from my setup. Each tool needed a different setting.

* For Claude Code, `--setting-sources project --strict-mcp-config` loads only the built-in skills and the project's `.claude/skills`, and the login still works.
* For Codex, `--ignore-user-config` still loads `.codex/AGENTS.md` and user skills from the home directory. `scripts/run.sh` points `HOME` and `CODEX_HOME` at a directory that holds only `auth.json`. (In the 2026-11-27 `#3411` runs, Codex ran under a personal profile that loaded a general pre-completion checklist skill; see [findings/wrap-3411.md](findings/wrap-3411.md#conditions).)
* In Bionic, I turned off "Use skills found in other apps" and web search. I set shell commands to need manual approval and approved only `npx -y modern-web-guidance@latest ...`.

Each run starts from a fresh copy of an empty git repository, with or without the skill, and uses it as the working directory. The scripts set `DISABLE_TELEMETRY=1` to turn off the skill's usage reporting. Bionic has no way to set it.


## Running the tests again

```sh
scripts/setup.sh                              # create work/ with the template and a Codex HOME
scripts/run.sh claude yes postal-ja 1         # <claude|codex> <yes|no> <task> <n> [model]
scripts/run.sh codex yes wrap-ja 1 gpt-6.1-terra
scripts/run-oss.sh qwen/qwen3.6-35b-a3b postal-ja 1
scripts/summarize.sh work                     # print retrieved guides, postal <input>, and typography CSS
NODE_PATH=/path/to/node_modules node scripts/measure-headings.cjs .
```

`setup.sh` copies `.codex/auth.json` from `HOME` into `work/`, which git ignores. `run-oss.sh` needs the LM Studio server running with the model loaded, for example with `lms load <model> -c 65536 -y`. `measure-headings.cjs` needs `playwright-core` and Google Chrome installed.

I cleaned up these scripts after the runs. They send the same prompts with the same flags, but I have not run them again in their current form.
