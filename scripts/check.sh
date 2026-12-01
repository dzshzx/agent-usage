#!/usr/bin/env bash
# 本仓只是说明页：核对仓里只有 README.md、LICENSE、AGENTS.md 和本脚本，多了少了都失败。
# 用法：bash scripts/check.sh，失败非零退出。
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

want=$'AGENTS.md\nLICENSE\nREADME.md\nscripts/check.sh'
have=$(git ls-files | LC_ALL=C sort)
if [[ $have != "$want" ]]; then
  echo "check: 本仓只放 README.md、LICENSE、AGENTS.md、scripts/check.sh，实际是：" >&2
  echo "$have" >&2
  exit 1
fi
echo "check: ALL OK"
