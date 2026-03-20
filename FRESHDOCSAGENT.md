# FRESHDOCSAGENT.md

## Purpose

When working in this repository, keep implementation, documentation, and changelog updates in the same change set.

## Commit-Policy Behavior

If a commit fails due to the documentation/changelog pre-commit hook, treat that failure as a required remediation step before completing the task.

### Required AI actions on hook failure

If hook output includes any of these markers:

- `AI_ACTION_REQUIRED=true`
- `DOCUMENTATION + CHANGELOG CHECK`
- `Commit blocked (strict mode).`

Then the agent must:

1. Identify code/config changes in staged files.
2. Update documentation files matching `required_doc_patterns` in `hook-doc-policy.json` (for example: `README.md`, `docs/**`, `CHANGELOG.md`).
3. Add a concise changelog entry that reflects real impact of the code change.
4. Stage updated docs/changelog files.
5. Retry commit once.

## Documentation quality rules

- Keep updates factual and grounded in the actual code diff.
- Do not invent features, endpoints, settings, or behavior.
- Keep updates minimal and scoped to the commit.
- If behavior is unchanged (refactor/format), add a brief note indicating no functional impact when required by policy.

## Changelog format

Use compact entries with:

- type: `Added`, `Changed`, `Fixed`, or `Docs`
- area/component name
- one-sentence impact summary

Example:

- `Changed`: Reconciliation filtering now ignores resolved exceptions in monthly metrics.

## Human fallback

If the agent cannot confidently determine correct documentation/changelog edits, stop and ask for clarification rather than guessing.
