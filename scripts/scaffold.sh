#!/usr/bin/env bash

set -euo pipefail

TARGET_DIR="${1:-.}"
FORCE="${2:-}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/../project"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Project source directory not found: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

created=0
skipped=0

while IFS= read -r -d '' source_path; do
  rel_path="${source_path#$SOURCE_DIR/}"
  target_path="$TARGET_DIR/$rel_path"

  if [[ -d "$source_path" ]]; then
    mkdir -p "$target_path"
    continue
  fi

  mkdir -p "$(dirname "$target_path")"

  if [[ -e "$target_path" && "$FORCE" != "--force" ]]; then
    echo "SKIP  $rel_path"
    skipped=$((skipped + 1))
    continue
  fi

  cp "$source_path" "$target_path"
  echo "WRITE $rel_path"
  created=$((created + 1))
done < <(find "$SOURCE_DIR" -mindepth 1 -print0)

echo
echo "Scaffold complete:"
echo "  target:  $TARGET_DIR"
echo "  created: $created"
echo "  skipped: $skipped"
