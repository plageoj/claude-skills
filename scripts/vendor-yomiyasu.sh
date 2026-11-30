#!/usr/bin/env bash
# yomiyasu スキルを上流から取り込み、使うプラグインに同梱する。
# 使い方: scripts/vendor-yomiyasu.sh [ref]   （ref を省くと既定のブランチの最新）
set -euo pipefail

repo=https://github.com/nanaism/yomiyasu.git
ref=${1:-}
plugins=(presentation video)

root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

git clone -q "$repo" "$tmp/yomiyasu"
if [ -n "$ref" ]; then
  git -C "$tmp/yomiyasu" checkout -q "$ref"
fi
commit=$(git -C "$tmp/yomiyasu" rev-parse HEAD)
version=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$tmp/yomiyasu/.claude-plugin/plugin.json")

for p in "${plugins[@]}"; do
  dest="$root/plugins/$p/skills/yomiyasu"
  rm -rf "$dest"
  cp -R "$tmp/yomiyasu/skills/yomiyasu" "$dest"
  printf '%s\n%s\n%s\n' "$repo" "$commit" "$version" > "$dest/.vendored-from"
  echo "plugins/$p/skills/yomiyasu <- yomiyasu $version ($commit)"
done
