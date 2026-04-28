#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
INSTALL_ROOT="$CLAUDE_DIR/paper-generator"
COMMANDS_DIR="$CLAUDE_DIR/commands"
SUBCOMMANDS_DIR="$COMMANDS_DIR/paper-generator"
AGENTS_DIR="$CLAUDE_DIR/agents"
PROJECT_ROOT="$INSTALL_ROOT/project"
TARGET_DIR="${1:-}"

mkdir -p "$COMMANDS_DIR" "$SUBCOMMANDS_DIR" "$AGENTS_DIR" "$INSTALL_ROOT"
mkdir -p "$INSTALL_ROOT/scripts"

cp "$REPO_ROOT/commands/"*.md "$SUBCOMMANDS_DIR/"
cp "$REPO_ROOT/agents/"*.md "$AGENTS_DIR/"
cp "$REPO_ROOT/scripts/scaffold.sh" "$INSTALL_ROOT/scripts/scaffold.sh"

rm -rf "$PROJECT_ROOT"
mkdir -p "$PROJECT_ROOT"
cp "$REPO_ROOT/paper-generator_plan.md" "$PROJECT_ROOT/paper-generator_plan.md"
cp -R "$REPO_ROOT/commands" "$PROJECT_ROOT/commands"
cp -R "$REPO_ROOT/agents" "$PROJECT_ROOT/agents"
cp -R "$REPO_ROOT/materials" "$PROJECT_ROOT/materials"
cp -R "$REPO_ROOT/plans" "$PROJECT_ROOT/plans"
cp -R "$REPO_ROOT/background" "$PROJECT_ROOT/background"
cp -R "$REPO_ROOT/drafts" "$PROJECT_ROOT/drafts"
cp -R "$REPO_ROOT/refs" "$PROJECT_ROOT/refs"
cp -R "$REPO_ROOT/figures" "$PROJECT_ROOT/figures"
cp -R "$REPO_ROOT/tables" "$PROJECT_ROOT/tables"

chmod +x "$INSTALL_ROOT/scripts/scaffold.sh"

cat > "$COMMANDS_DIR/paper-generator.md" <<'EOF'
# /paper-generator

현재 작업 디렉터리 또는 사용자가 지정한 경로에 `paper-generator` 데모 구조를 생성한다.

## 실행 규칙

1. 대상 경로를 결정한다.
   - `$ARGUMENTS`가 비어 있으면 현재 디렉터리를 사용한다.
   - `$ARGUMENTS`가 있으면 해당 경로를 대상 디렉터리로 사용한다.
2. 아래 스크립트를 실행한다.

```bash
~/.claude/paper-generator/scripts/scaffold.sh "${ARGUMENTS:-.}"
```

3. 생성된 파일과 건너뛴 파일을 요약한다.
4. 완료 후 아래 순서로 다음 작업을 안내한다.
   - `materials/`에 자료 추가
   - `/paper-generator/brainstorm`
   - `/paper-generator/search_background`
   - `/paper-generator/methodology`
   - `/paper-generator/result`
   - `/paper-generator/references`

## 주의

- 기존 파일이 있으면 덮어쓰지 않는다.
- 강제 덮어쓰기가 필요하면 사용자가 직접 `~/.claude/paper-generator/scripts/scaffold.sh <path> --force`를 실행하도록 안내한다.
EOF

if [[ -n "$TARGET_DIR" ]]; then
  "$INSTALL_ROOT/scripts/scaffold.sh" "$TARGET_DIR"
fi

cat <<EOF
Installed paper-generator assets into:
  - Commands: $COMMANDS_DIR
  - Subcommands: $SUBCOMMANDS_DIR
  - Agents: $AGENTS_DIR
  - Runtime files: $INSTALL_ROOT

Workspace scaffold:
  - Target: ${TARGET_DIR:-not created}

Available commands after restart/reload of Claude:
  - /paper-generator
  - /paper-generator/brainstorm
  - /paper-generator/search_background
  - /paper-generator/methodology
  - /paper-generator/result
  - /paper-generator/references
EOF
