#!/usr/bin/env bash
# Preview merged fork PRs. Discuss larger changes in an upstream issue first.
# Keep core PRs focused and add tests.
set -euo pipefail
if [[ ${1:-} != work || ${2:-} != master ]]; then
  echo 'usage: scripts/open_upstream_pr.sh work master --pr NUMBER --issue NUMBER --title TITLE [--publish]' >&2
  exit 2
fi
revision=4b1a7b774dd30bb1f3203733e887090ff9a41a4a
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
for file in submission_policy.py submit_upstream.py; do
  gh api --hostname github.com -H 'Accept: application/vnd.github.raw+json' \
    "repos/leejongyoung/egovframe-docs/contents/scripts/$file?ref=$revision" > "$tmp/$file"
done
python3 -E -s "$tmp/submit_upstream.py" leejongyoung/herdr-core herdrdev/herdr-core "$@"
