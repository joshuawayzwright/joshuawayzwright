#!/usr/bin/env bash
# Measures progress towards the Claude for Open Source Program criteria.
# Read-only: it only calls the GitHub API through the gh CLI. Needs gh, jq and GNU or BSD date.
# Needs bash 4 or later. AI coding agents (Copilot, claude) and bots are not counted as outside contributors.
# Usage: scripts/oss-progress.sh [github-user] [repo ...]
# With no repos, it checks every public, non-fork repository the user owns.
set -euo pipefail

user="${1:-joshuawayzwright}"
shift || true
since="$(date -u -d '12 months ago' +%F 2>/dev/null || date -u -v-12m +%F)"

if [ "$#" -gt 0 ]; then
  repos=("$@")
else
  mapfile -t repos < <(gh api "users/$user/repos?per_page=100&type=owner" \
    --jq '.[] | select(.private | not) | select(.fork | not) | .name')
fi

echo "Claude for Open Source criteria for @$user (window: $since to today)"
echo

external=$(gh api -X GET search/issues \
  -f q="author:$user is:pr is:merged -user:$user merged:>=$since" --jq '.total_count')
echo "Active contributor: $external of 100 merged pull requests to repos you don't own"
echo

echo "Community builder: unique outside contributors with merged pull requests (need 20 in one repo)"
best=0
for repo in "${repos[@]}"; do
  count=0
  page=1
  logins=""
  while :; do
    batch=$(gh api "repos/$user/$repo/pulls?state=closed&per_page=100&page=$page" \
      --jq ".[] | select(.merged_at != null and .merged_at >= \"$since\") | .user.login" 2>/dev/null) || break
    [ -z "$batch" ] && break
    logins+="$batch"$'\n'
    page=$((page + 1))
    [ "$page" -gt 10 ] && break
  done
  count=$( { printf '%s' "$logins" | grep -v -x -e "$user" -e '' -e Copilot -e claude | grep -v '\[bot\]$' || true; } | sort -u | wc -l | tr -d ' ')
  stars=$(gh api "repos/$user/$repo" --jq '.stargazers_count' 2>/dev/null || echo '?')
  printf '  %-28s %3s outside contributors  %5s stars\n' "$repo" "$count" "$stars"
  [ "$count" -gt "$best" ] && best=$count
done
echo "  Best repo: $best of 20"
echo

echo "Checked by hand (no simple API):"
echo "  Dependents: https://github.com/$user/<repo>/network/dependents (need 500 repos or 100 packages)"
echo "  Downloads: npm, PyPI or crates.io stats for any packages you publish (need 200,000 a month combined)"
echo "  Criticality: OpenSSF criticality score of 0.4 or above (https://github.com/ossf/criticality_score)"
