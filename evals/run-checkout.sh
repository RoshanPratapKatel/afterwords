#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")/.."
transcript=$(cat evals/checkout.txt)
model=${AFTERWORDS_EVAL_MODEL:-auto}
report=evals/checkout.actual.md
draft=$(mktemp "${report}.XXXXXX")
trap 'rm -f -- "$draft"' EXIT

copilot --model "$model" --silent --prompt "Draft the human postmortem now from these completed interview notes. Return only the report in Markdown; do not write files.

$transcript" > "$draft"

if [[ ! -s "$draft" ]]; then
  printf 'Checkout eval: Copilot returned an empty report.\n' >&2
  exit 1
fi

mv -- "$draft" "$report"
printf 'Report saved to %s. Grade it against evals/checkout.expect.md.\n' "$report"
