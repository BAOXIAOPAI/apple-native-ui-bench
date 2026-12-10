#!/bin/bash
# apple-native-ui 对比实验 · skill 隔离开关
# 用法：
#   ./isolate-skills.sh control     # 清空所有设计类 skill（控制组）
#   ./isolate-skills.sh treatment   # 只保留 apple-native-ui（处理组）
#   ./isolate-skills.sh restore     # 全部还原
#   ./isolate-skills.sh status      # 查看当前状态

set -euo pipefail

SKILLS_DIR="$HOME/.agents/skills"
STASH_DIR="$HOME/.agents/.skills-stash"
MANIFEST="$STASH_DIR/moved.txt"

DESIGN_SKILLS=(
  apple-native-ui
  banner-design
  brand
  design
  design-system
  design-taste-frontend
  frontend-design
  mobile-liquid-glass
  slides
  ui-styling
  ui-ux-pro-max
  web-design-guidelines
)

usage() {
  echo "用法: $0 {control|treatment|restore|status}"
  exit 1
}

do_status() {
  echo "当前 $SKILLS_DIR 内容："
  if [ -d "$SKILLS_DIR" ]; then
    ls -1 "$SKILLS_DIR" | sed 's/^/  /'
  else
    echo "  (目录不存在)"
  fi
  echo
  if [ -d "$STASH_DIR" ] && [ -f "$MANIFEST" ]; then
    echo "已暂存（$STASH_DIR）："
    sed 's/^/  /' "$MANIFEST"
  else
    echo "暂存区为空"
  fi
}

do_control() {
  mkdir -p "$STASH_DIR"
  : > "$MANIFEST"
  for s in "${DESIGN_SKILLS[@]}"; do
    if [ -d "$SKILLS_DIR/$s" ]; then
      mv "$SKILLS_DIR/$s" "$STASH_DIR/$s"
      echo "$s" >> "$MANIFEST"
      echo "  移出: $s"
    fi
  done
  echo
  echo "控制组就绪。开新会话后确认没有任何设计类 skill。"
}

do_treatment() {
  do_control >/dev/null
  # 只放回 apple-native-ui
  if [ -d "$STASH_DIR/apple-native-ui" ]; then
    mv "$STASH_DIR/apple-native-ui" "$SKILLS_DIR/apple-native-ui"
    grep -v '^apple-native-ui$' "$MANIFEST" > "$MANIFEST.tmp" || true
    mv "$MANIFEST.tmp" "$MANIFEST"
    echo "处理组就绪：只加载 apple-native-ui"
  else
    echo "错误：暂存区里没有 apple-native-ui，先确认源目录存在" >&2
    exit 1
  fi
}

do_restore() {
  if [ ! -d "$STASH_DIR" ]; then
    echo "没有需要还原的内容"
    return
  fi
  local n=0
  for d in "$STASH_DIR"/*; do
    [ -e "$d" ] || continue
    local name
    name=$(basename "$d")
    [ "$name" = "moved.txt" ] && continue
    if [ ! -e "$SKILLS_DIR/$name" ]; then
      mv "$d" "$SKILLS_DIR/$name"
      echo "  还原: $name"
      n=$((n+1))
    fi
  done
  rm -f "$MANIFEST"
  echo "还原完成（$n 个）"
}

case "${1:-}" in
  control)   do_control ;;
  treatment) do_treatment ;;
  restore)   do_restore ;;
  status)    do_status ;;
  *)         usage ;;
esac
