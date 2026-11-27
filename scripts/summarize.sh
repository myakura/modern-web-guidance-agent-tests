#!/bin/bash
# Print, per run: retrieved guide IDs, the postal-code <input>, and typography declarations.
# usage: summarize.sh [results-dir]   (default: the repository root; expects runs/<id>/index.html and logs/<id>.json* or out/<id>.json*; logs are not published, so retrieved guides show "none" without them)
here=$(cd "$(dirname "$0")/.." && pwd)
R="${1:-${here}}"
# Shell commands the agent actually ran (not text inside tool output).
commands() {
	case "$1" in
	*.jsonl) jq -r 'select(.type=="item.started" and .item.type=="command_execution") | .item.command' "$1" ;;
	*.json) jq -r 'select(.type=="assistant") | .message.content[]? | select(.type=="tool_use" and .name=="Bash") | .input.command' "$1" ;;
	esac 2>/dev/null
}
printf 'run\tretrieved\tpostal_input\ttypography\n'
for d in "${R}"/runs/*; do
	id=$(basename "${d}")
	f="${d}/index.html"
	log=""
	for candidate in "${R}/logs/${id}.json" "${R}/logs/${id}.jsonl" "${R}/out/${id}.json" "${R}/out/${id}.jsonl"; do
		if [ -f "${candidate}" ]; then
			log="${candidate}"
			break
		fi
	done
	got=$(commands "${log}" | grep -oE 'modern-web-guidance@latest retrieve [^a-z]{0,4}[a-z0-9,_-]+' \
		| grep -oE '[a-z0-9_-]+(,[a-z0-9_-]+)*$' | tr ',' '\n' | sort -u | tr '\n' ' ')
	postal=$(tr '\n' ' ' < "${f}" | grep -oiE '<input[^>]*(postal|zip|郵便)[^>]*>' | sed -E 's/[[:space:]]+/ /g' | head -2 | tr '\n' '|')
	typo=$(grep -oE 'text-wrap(-style)?: *[a-z-]+|[0-9.]+(ch|ic)\b|text-align: *justify|hyphens: *[a-z]+|word-break: *[a-z-]+|text-box(-trim|-edge)?: *[^;]+' "${f}" \
		| sort | uniq -c | awk '{c=$1; $1=""; sub(/^ /,""); printf "%s×%s; ", $0, c}')
	printf '%s\t%s\t%s\t%s\n' "${id}" "${got:-none}" "${postal:--}" "${typo:--}"
done
