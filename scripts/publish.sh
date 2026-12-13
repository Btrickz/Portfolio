#!/usr/bin/env bash
set -euo pipefail

MSG="${1:-Update site content}"

git add .
git commit -m "$MSG" || true
git push

echo "✅ Pushed to GitHub. GitHub Actions should deploy shortly."
