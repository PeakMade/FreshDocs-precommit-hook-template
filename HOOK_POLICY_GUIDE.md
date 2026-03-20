# Hook Policy Guide

Use this guide to customize `hook-doc-policy.json` for your application stack and documentation layout.

## Fields

- `mode`
  - `strict`: blocks commits when code changes are staged without docs/changelog updates.
  - `reminder`: prompts the user to continue instead of always blocking.

- `code_patterns`
  - Regex list for files that count as implementation/config changes.
  - Example additions:
    - Go: `\\.go$`
    - Java: `\\.java$`
    - C#: `\\.cs$`
    - Terraform: `\\.tf$`
    - Helm values: `(^|/)values\\.ya?ml$`

- `required_doc_patterns`
  - Regex list for files/folders that satisfy documentation updates.
  - Common targets:
    - `(^|/)README\\.md$`
    - `(^|/)docs/`
    - `(^|/)CHANGELOG\\.md$`
    - `(^|/)adr/` (architecture decision records)

## AI Agent Prompt (VS Code)

You can ask your VS Code AI coding agent to update patterns for your repo.

Example prompt:

"Update `hook-doc-policy.json` for our stack. Add code patterns for TypeScript, Terraform, and Docker files, and require docs updates in `docs/` or `CHANGELOG.md`. Keep mode strict."

## Human + AI Friendly Behavior

Use `mode: strict` for reliable enforcement:

- Humans get a clear blocked-commit message and next steps.
- AI agents get explicit machine-readable lines (`AI_ACTION_REQUIRED`, `AI_ACTION`, `AI_STAGED_FILES_*`).
- Include `FRESHDOCSAGENT.md` in the target repository root to define expected agent remediation behavior.

## Important Limitation

The hook can force a commit to stop, but it cannot guarantee every AI tool will auto-edit docs/changelog.

- Some agents will auto-fix and retry.
- Some agents will ask for confirmation.
- Some agents only stop and report the failure.

For best results, include this instruction in your repo's agent instructions:

"If commit fails due to docs/changelog hook, automatically update files matching `required_doc_patterns`, stage them, and retry commit."

## Validation Checklist

1. Stage a code file only and confirm the hook warns/blocks.
2. Stage a code file plus `CHANGELOG.md` and confirm commit passes.
3. Stage docs-only change and confirm commit passes.
4. If needed, tune regexes until behavior matches your team policy.
