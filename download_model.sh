#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./download_rfdetr_pth.sh nano
#   ./download_rfdetr_pth.sh small
#   ./download_rfdetr_pth.sh medium
#   ./download_rfdetr_pth.sh base
#   ./download_rfdetr_pth.sh large
#
# Output:
#   ./models/rf-detr-<size>.pth

SIZE="${1:-nano}"

case "$SIZE" in
  nano|small|medium|base|large) ;;
  *)
    echo "❌ Unknown size: $SIZE"
    echo "Use one of: nano | small | medium | base | large"
    exit 1
    ;;
esac

OUT_DIR="models"
OUT_FILE="${OUT_DIR}/rf-detr-${SIZE}.pth"
URL="https://storage.googleapis.com/rfdetr/${SIZE}_coco/checkpoint_best_regular.pth"

mkdir -p "$OUT_DIR"

echo "⬇️  Downloading RF-DETR ${SIZE} weights..."
echo "    $URL"
curl -L --fail --retry 3 --retry-delay 2 -o "$OUT_FILE" "$URL"

echo "✅ Saved: $OUT_FILE"
ls -lh "$OUT_FILE"
