#!/usr/bin/env bash
#
# CI artifact — not part of the SDK.
#
# Rehearses `cargo release patch` on a throwaway copy of the checkout so that
# release.toml and cliff.toml are exercised before a real release:
#   - a dry run leaves the working tree clean, and
#   - a real run (no push, no publish) makes one release commit holding only
#     the version bump and sdk/CHANGELOG.md, and leaves the tree clean.
#
# Needs full history with tags, plus `cargo-release` and `git-cliff` on PATH.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

git clone --quiet "$repo_root" "$scratch/repo"
cd "$scratch/repo"
git checkout --quiet -B release-rehearsal
git config user.name "release-rehearsal"
git config user.email "release-rehearsal@invalid"

require_clean() {
  local status
  status="$(git status --porcelain)"
  if [ -n "$status" ]; then
    echo "::error::$1 left the working tree dirty:"
    echo "$status"
    exit 1
  fi
}

# A commit cliff.toml groups, so the rehearsal always has a section to write,
# even when HEAD is itself a release commit or holds only skipped commits.
git commit --allow-empty --quiet -m "fix: release rehearsal"
before="$(git rev-parse HEAD)"

cargo release patch --no-push --no-publish --allow-branch '*'
require_clean "cargo release dry run"
[ "$(git rev-parse HEAD)" = "$before" ] || { echo "::error::dry run made a commit"; exit 1; }

cargo release patch --execute --no-confirm --no-verify --no-push --no-publish --allow-branch '*'
require_clean "cargo release --execute"

[ "$(git rev-list --count "$before..HEAD")" = 1 ] || { echo "::error::expected exactly one release commit"; exit 1; }
changed="$(git diff --name-only "$before" HEAD | sort | tr '\n' ' ')"
[ "$changed" = "Cargo.lock Cargo.toml sdk/CHANGELOG.md " ] || {
  echo "::error::release commit changed unexpected files: $changed"
  exit 1
}

version="$(git describe --tags --exact-match HEAD)"

# Every section must be a stable v* tag, newest first, starting at the new
# version; a release of only skipped commits may have none. A newest section
# not bounded by the previous v* tag would swallow every older section.
sections="$(sed -n 's/^## \[\([^]]*\)\].*/\1/p' sdk/CHANGELOG.md)"
tags="$(git tag --merged HEAD --sort=-v:refname \
  | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sed 's/^v//')"
in_order="$(grep -Fx -f <(echo "$sections") <<<"$tags" || true)"
if [ "$sections" != "$in_order" ] || [ "$(head -n1 <<<"$sections")" != "${version#v}" ] \
  || { [ "$(wc -l <<<"$tags")" -gt 1 ] && [ "$(wc -l <<<"$sections")" -lt 2 ]; }; then
  echo "::error::sdk/CHANGELOG.md sections do not follow the v* tags"
  diff <(echo "$tags") <(echo "$sections") || true
  exit 1
fi

newest="$(awk '/^## \[/{n++} n==1' sdk/CHANGELOG.md)"
grep -q "Release rehearsal" <<<"$newest" || {
  echo "::error::the $version section does not list the commits since the last v* tag"
  exit 1
}
echo "release rehearsal ok: $version"
