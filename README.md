# Reusable Pre-Commit Docs + Changelog Hook

This template enforces a simple rule for any application:

- If staged files include code/config changes,
- then staged files must also include documentation and changelog updates.

The template is app-agnostic and configurable through `hook-doc-policy.json`.

## Folder Contents

- `.githooks/pre-commit` (Bash)
- `.githooks/pre-commit.ps1` (PowerShell)
- `install-hooks.sh` (Linux/macOS)
- `install-hooks.ps1` (Windows)
- `hook-doc-policy.json` (patterns to customize)
- `FRESHDOCSAGENT.md` (AI agent behavior guidance for hook remediation)

## Quick Start

1. Copy this entire `hook-template` folder into the root of your target repo.
2. In that target repo, edit `hook-doc-policy.json` for your app.
3. Run installer:
   - Windows: `./install-hooks.ps1`
   - Linux/macOS: `./install-hooks.sh`

### AI Assist Tip

In VS Code, you can ask your AI coding agent to update `hook-doc-policy.json` for your tech stack and documentation layout.

Example prompt:

"Update hook-doc-policy.json so code_patterns match our stack files and required_doc_patterns match our docs and changelog paths."

## Policy Configuration

`hook-doc-policy.json` contains:

- `code_patterns`: Regex patterns treated as implementation changes.
- `required_doc_patterns`: Regex patterns that satisfy docs/changelog updates.
- `mode`: `strict` or `reminder`.
  - `strict`: blocks commit when docs/changelog are missing.
  - `reminder`: prompts user to continue.

For step-by-step customization examples, see `HOOK_POLICY_GUIDE.md`.

## Typical Customizations

- Add language/file patterns (`.go`, `.java`, `.tsx`, etc.)
- Require docs in `docs/` and `CHANGELOG.md`
- Require architecture docs for infra changes

## Notes

- Hook checks staged files only (`git diff --cached --name-only`).
- Emergency bypass still exists via `git commit --no-verify`.
- Best practice: enforce same policy in CI for consistency.
- In `strict` mode, output is human-readable and AI-readable to help coding agents auto-remediate.
- AI auto-remediation depends on the agent/tool configuration; see `HOOK_POLICY_GUIDE.md`.
- Include `FRESHDOCSAGENT.md` in the target repository root so AI agents consistently follow remediation behavior.
