#!/usr/bin/env bash
# 将 skills/ 下的每个 Skill 软链接到 Agent 的 Skill 目录，默认 ~/.agents/skills。
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
targets=("$@")
[ ${#targets[@]} -eq 0 ] && targets=("$HOME/.agents/skills")

status=0
for dir in "${targets[@]}"; do
  mkdir -p "$dir"
  for src in "$root"/skills/*/; do
    src="${src%/}"
    dest="$dir/$(basename "$src")"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "已存在 $dest"
    elif [ -e "$dest" ] || [ -L "$dest" ]; then
      echo "跳过 $dest：已被其他文件或链接占用" >&2
      status=1
    else
      ln -s "$src" "$dest"
      echo "已链接 $dest"
    fi
  done
done
exit $status
