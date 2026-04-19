#!/usr/bin/env bash
# Prepares git commits for app-ads hosting. You still create the GitHub repo (empty) once in the browser.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

GITHUB_USER="${GITHUB_USER:-}"
REPO="${REPO:-geeta-saar-app-ads}"

if [[ -z "$GITHUB_USER" ]]; then
  echo "Usage: GITHUB_USER=yourGitHubUsername [REPO=geeta-saar-app-ads] $0"
  exit 1
fi

if [[ ! -f app-ads.txt ]]; then
  echo "app-ads.txt missing in $ROOT"
  exit 1
fi

if [[ ! -d .git ]]; then
  git init
  git branch -M main
fi

git add app-ads.txt index.html .nojekyll README.md publish.sh 2>/dev/null || true
git status --short
if git diff --cached --quiet && git diff --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "chore: app-ads.txt for AdMob verification"
fi

REMOTE_URL="https://github.com/${GITHUB_USER}/${REPO}.git"
SITE_URL="https://${GITHUB_USER}.github.io/${REPO}/"
ADS_URL="https://${GITHUB_USER}.github.io/${REPO}/app-ads.txt"

echo ""
echo "=== Next steps ==="
echo "1. Create an EMPTY repo (no README): https://github.com/new?name=${REPO}"
echo ""
echo "2. Add remote and push (first time):"
echo "   git remote remove origin 2>/dev/null || true"
echo "   git remote add origin ${REMOTE_URL}"
echo "   git push -u origin main"
echo ""
echo "3. GitHub: Settings → Pages → Branch main, folder / (root)"
echo ""
echo "4. Verify in browser: ${ADS_URL}"
echo ""
echo "5. Play Console → Website: ${SITE_URL}"
echo "   (same host as app-ads.txt; trailing slash optional but be consistent)"
echo ""
