#!/usr/bin/env bash
# 把 skills/ 下五个技能拷贝到目标 skill 根目录（默认 ~/.agents/skills）
# 用拷贝而非软链接：Codex 的 ~/.codex/skills 跳过软链接
set -euo pipefail
DEST="${1:-$HOME/.agents/skills}"
SRC="$(cd "$(dirname "$0")/skills" && pwd)"
mkdir -p "$DEST"
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  rm -rf "$DEST/$name"
  cp -r "$d" "$DEST/$name"
  echo "installed: $DEST/$name"
done
echo "done. skills installed to $DEST"
