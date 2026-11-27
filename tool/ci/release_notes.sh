#!/usr/bin/env bash
# 生成 Release 说明：取 CHANGELOG.md 里对应版本的段落（应用内更新弹窗读的就是这份）。
# 用法：release_notes.sh <版本号> [输出文件，默认 notes.md]
# 各平台 workflow 发布时都会调用，内容完全一致，所以并发上传不会互相覆盖成不同文案。
set -euo pipefail

version="${1:?需要版本号}"
out="${2:-notes.md}"

awk -v v="$version" '/^## /{p = ($2 == "v" v)} p' CHANGELOG.md | tail -n +2 > "$out"
if [ ! -s "$out" ]; then
  printf '云音 v%s\n' "$version" > "$out"
fi

cat "$out"
