#!/usr/bin/env bash
set -euo pipefail

TYPE="${1:-patch}" # patch|minor|major

current_line="$(grep '^version:' pubspec.yaml | awk '{print $2}')"
semver="${current_line%%+*}"
build="${current_line##*+}"

IFS='.' read -r major minor patch <<< "$semver"

case "$TYPE" in
  patch) patch=$((patch + 1)) ;;
  minor) minor=$((minor + 1)); patch=0 ;;
  major) major=$((major + 1)); minor=0; patch=0 ;;
  *) echo "[ERROR] type must be patch|minor|major"; exit 1 ;;
esac

build=$((build + 1))
next="${major}.${minor}.${patch}+${build}"

sed -i '' "s/^version:.*/version: ${next}/" pubspec.yaml

echo "[OK] version bumped to ${next}"
