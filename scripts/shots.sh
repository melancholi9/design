#!/usr/bin/env bash
# =========================================================
# scripts/shots.sh — 3幅スクリーンショット検証
#
# 使い方:
#   scripts/shots.sh <対象html> [出力dir] [高さpx]
# 例:
#   scripts/shots.sh industries/clinic/sample/index.html /tmp/shots 5200
#
# 375px はヘッドレスChromiumの最小ウィンドウ幅(500px)の制約により
# 幅375のiframeハーネス経由で撮影する（CLAUDE.md「375pxの罠」参照）。
# =========================================================
set -euo pipefail

CHROME=/opt/pw-browsers/chromium
FLAGS="--headless=new --disable-gpu --no-sandbox --hide-scrollbars"

PAGE=$(realpath "$1")
OUT=${2:-/tmp/shots}
HEIGHT=${3:-5200}

# 出力名: .../industries/<id>/sample/index.html → <id>、それ以外は親ディレクトリ名
PARENT=$(basename "$(dirname "$PAGE")")
if [ "$PARENT" = "sample" ] || [ "$PARENT" = "base" ]; then
  NAME=$(basename "$(dirname "$(dirname "$PAGE")")")
else
  NAME=$PARENT
fi

mkdir -p "$OUT"

# 768 / 1280 は直接撮影
for W in 768 1280; do
  "$CHROME" $FLAGS --screenshot="$OUT/$NAME-$W.png" \
    --window-size=$W,$HEIGHT "file://$PAGE" 2>/dev/null
done

# 375 は iframe ハーネス経由
HARNESS=$(mktemp --suffix=.html)
cat > "$HARNESS" <<EOF
<!DOCTYPE html><html><head><meta charset="UTF-8">
<style>body{margin:0}iframe{border:0;display:block}</style></head>
<body><iframe src="file://$PAGE" width="375" height="$HEIGHT"></iframe></body></html>
EOF
"$CHROME" $FLAGS --screenshot="$OUT/$NAME-375.png" \
  --window-size=500,$HEIGHT "file://$HARNESS" 2>/dev/null
rm -f "$HARNESS"

echo "saved: $OUT/$NAME-{375,768,1280}.png"
