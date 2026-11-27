#!/usr/bin/env bash
# 求本次构建的版本号，供各平台 workflow 共用。
#   tag v1.1.25  -> 1.1.25
#   其他分支       -> 1.1.25-dev（取自 pubspec.yaml，产物名带 -dev 以免被当成正式版）
# 抽成脚本的原因：Android / Windows / macOS / Linux 四个 workflow 都要用同一个版本号，
# 各自写一遍 sed 迟早会漂移（例如只有一处记得去掉 +build 后缀）。
set -euo pipefail

if [[ "${GITHUB_REF:-}" == refs/tags/v* ]]; then
  printf '%s\n' "${GITHUB_REF#refs/tags/v}"
  exit 0
fi

base="$(grep -E '^version:' pubspec.yaml | head -1 | sed -E 's/^version:[[:space:]]*([^+]+).*/\1/' | tr -d '[:space:]')"
if [ -z "$base" ]; then
  echo "pubspec.yaml 里找不到 version" >&2
  exit 1
fi
printf '%s-dev\n' "$base"
