#!/bin/bash
# Run one task with Codex against a model served by LM Studio.
# usage: run-oss.sh <model> <task> <n>   (task: a file name under prompts/ without .txt)
#   e.g. run-oss.sh qwen/qwen3.6-35b-a3b postal-ja 1
# Requires: setup.sh already run, the LM Studio server running and the model loaded
#   (lms server start; lms load <model> -c 65536 -y).
# Output: ${WORK}/runs/<id>/index.html, logs in ${WORK}/out/<id>.*
# HOME points to a directory whose config.toml only selects the lmstudio provider;
# without model_provider, codex exec stops with "modelProviderMismatch".
set -u
here=$(cd "$(dirname "$0")/.." && pwd)
WORK="${WORK:-${here}/work}"
model=$1 task=$2 n=$3
id="oss-$(basename "${model}")-yes-${task}-${n}"
dir="${WORK}/runs/${id}"
h="${WORK}/oss-home"
mkdir -p "${h}/.codex" "${WORK}/out"
printf 'model_provider = "lmstudio"\noss_provider = "lmstudio"\n' > "${h}/.codex/config.toml"
rm -rf "${dir}"; mkdir -p "${dir}"
cp -R "${WORK}/template/." "${dir}/"
prompt_file="${here}/prompts/${task}.txt"
[ -f "${prompt_file}" ] || { echo "unknown task: ${task}" >&2; exit 2; }
prompt=$(cat "${prompt_file}")
export DISABLE_TELEMETRY=1
cd "${dir}" || exit 1
start=$(date +%s)
# stdin must be closed or codex exec waits for more input
NPM_CONFIG_CACHE="${dir}/.npm-cache" HOME="${h}" CODEX_HOME="${h}/.codex" \
	timeout 2400 codex exec --oss --local-provider lmstudio -m "${model}" --skip-git-repo-check --ephemeral \
	--sandbox workspace-write -c sandbox_workspace_write.network_access=true \
	--json "${prompt}" < /dev/null > "${WORK}/out/${id}.jsonl" 2> "${WORK}/out/${id}.err"
rc=$?
echo "${id} rc=${rc} secs=$(( $(date +%s) - start ))"
