#!/usr/bin/env bash
set -euo pipefail

echo "Installing reusable pre-commit docs/changelog hook..."

if [[ ! -d ".git" ]]; then
  echo "Run this script from a git repository root."
  exit 1
fi

if [[ ! -f ".githooks/pre-commit" ]]; then
  echo "Missing .githooks/pre-commit in current directory."
  exit 1
fi

mkdir -p .git/hooks
cp .githooks/pre-commit .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit

if [[ ! -f "hook-doc-policy.json" ]]; then
  echo "Warning: hook-doc-policy.json not found in repo root."
  echo "Copy and customize it before committing."
fi

echo "Installed .git/hooks/pre-commit"
