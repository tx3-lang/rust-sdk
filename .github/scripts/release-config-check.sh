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
grep -q "^## \[${version#v}\]" sdk/CHANGELOG.md || {
  echo "::error::sdk/CHANGELOG.md has no section for $version"
  exit 1
}
echo "release rehearsal ok: $version"
