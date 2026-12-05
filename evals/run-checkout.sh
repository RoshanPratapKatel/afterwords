#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")/.."
instructions=$(cat prompts/postmortem.md)
transcript=$(cat evals/checkout.txt)
model=${AFTERWORDS_EVAL_MODEL:-auto}
report=evals/checkout.actual.md
draft=$(mktemp "${report}.XXXXXX")
trap 'rm -f -- "$draft"' EXIT

copilot --no-custom-instructions --model "$model" --silent --prompt "$instructions

Draft the human postmortem now from the completed interview notes below. Return only the report in Markdown; do not write files.

Completed interview notes:
$transcript" > "$draft"

if [[ ! -s "$draft" ]]; then
  printf 'Checkout eval: Copilot returned an empty report.\n' >&2
  exit 1
fi

mv -- "$draft" "$report"
printf 'Report saved to %s. Grade it against evals/checkout.expect.md.\n' "$report"
