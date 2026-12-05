# Working on Afterwords

Afterwords helps users turn incident details into clear, blameless postmortems.
This file guides contributors; it does not define the product agent’s behavior.

## Where to work

- `apps/web/`: the Next.js app. Follow its scoped `AGENTS.md` for Next.js-specific guidance.
- `prompts/postmortem.md`: the product agent’s interview and reporting instructions.
- `evals/`: the checkout scenario, runner, and manual grading rubric.

## How to verify changes

Run commands from the repo root. Use `pnpm install --frozen-lockfile` to install dependencies and `pnpm dev` to start the app.

- Enable the versioned pre-commit hook once per clone with `git config --local core.hooksPath .githooks`. It runs lint and type-checking before each commit.
- For app or workspace changes, run `pnpm lint`, `pnpm typecheck`, and `pnpm build`. If behavior changed, exercise the affected flow and report what you verified.
- For product prompt changes, run `bash evals/run-checkout.sh` and grade the report against `evals/checkout.expect.md`. A saved report is not a pass. The runner replaces `evals/checkout.actual.md`; keep that output out of unrelated changes.

## Working boundaries

Keep changes scoped and preserve existing work. Report failed or skipped checks.
Only push, deploy, or change secrets or access permissions when explicitly requested.
