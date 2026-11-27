#!/bin/bash
# Prepare the work directory used by run.sh:
#   ${WORK}/template    empty git repo with modern-web-guidance installed at project level
#   ${WORK}/codex-home  HOME for Codex that holds only auth.json
# WORK defaults to ./work next to this script's parent directory.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
WORK="${WORK:-${here}/work}"
codex_dir=".codex"
mkdir -p "${WORK}/template" "${WORK}/codex-home/${codex_dir}" "${WORK}/runs" "${WORK}/out"
cp "${HOME}/${codex_dir}/auth.json" "${WORK}/codex-home/${codex_dir}/"
cd "${WORK}/template"
git init -q
# installs to ./.agents/skills/modern-web-guidance, symlinked from ./.claude/skills
npx -y modern-web-guidance@latest install -a claude-code codex -y < /dev/null
