#!/usr/bin/env bash
# Build de production puis publication du site (/app/site) sur une branche GitHub.
set -euo pipefail

read -r -p "Utilisateur GitHub : " GH_USER
read -r -p "Repo : " GH_REPO
read -r -p "Branche : " BRANCH
read -r -s -p "PAT GitHub : " GH_PAT; echo

rm -rf /app/site/vendor /app/site/fonts
(cd /app && npm run build)

dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

git clone -q "https://$GH_USER:$GH_PAT@github.com/$GH_USER/$GH_REPO.git" "$dir/repo"
cd "$dir/repo"
git config user.name "$GH_USER"
git config user.email "$GH_USER@users.noreply.github.com"
git checkout -q -B "$BRANCH" "origin/$BRANCH" 2>/dev/null || git checkout -q -B "$BRANCH"

find . -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
cp -a /app/site/. .
git add -A
git diff --cached --quiet || git commit -qm "Publish site $(date -u +%F)"
git push -q -u origin "$BRANCH"
echo "Publié sur $GH_USER/$GH_REPO, branche $BRANCH"
