#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/docs/final-archive/polka-ai-final"
ZIP="$ROOT/docs/final-archive/polka-ai-final.zip"
rm -rf "$OUT" "$ZIP"
mkdir -p "$OUT/04-prompt-logs" "$OUT/06-tech" "$OUT/07-optional"

cp "$ROOT/docs/stage2/2.3-one-page.md" "$OUT/01-one-page.md"
cp "$ROOT/docs/stage3/presentation.html" "$OUT/02-presentation.html"
# 03-video-pitch.mp4 — добавить после записи
cp "$ROOT/docs/stage2/prompt-log-stage2.md" "$OUT/04-prompt-logs/stage2-prompt-log.md"
cp "$ROOT/docs/stage3/prompt-log-stage3.md" "$OUT/04-prompt-logs/stage3-prompt-log.md"
cp "$ROOT/docs/stage1-snapshots/1.9-one-page.txt" "$OUT/05-market-context-NOTE.txt"
printf '%s\n' "Положите сюда файл контекста рынка 1.4 из Drive (1.4 Контекст рынка .md)." > "$OUT/05-PUT-market-context-here.txt"

cp "$ROOT/docs/stage2/00-mvp-defaults.md" "$OUT/06-tech/"
cp "$ROOT/docs/stage2/2.1-architecture.md" "$OUT/06-tech/"
cp "$ROOT/docs/stage2/2.1b-api-and-db.md" "$OUT/06-tech/"
cp "$ROOT/docs/stage2/2.2-tech-stack.md" "$OUT/06-tech/"

cp "$ROOT/docs/stage3/3.1-finance.md" "$OUT/07-optional/"
cp "$ROOT/docs/stage3/3.2-gtm.md" "$OUT/07-optional/"
cp "$ROOT/docs/stage3/3.4-consistency-check.md" "$OUT/07-optional/"
cp "$ROOT/docs/stage3/tech-lead-pitch-script.md" "$OUT/07-optional/"
cp "$ROOT/docs/stage4/pitch-run-of-show.md" "$OUT/07-optional/"
cp "$ROOT/docs/final-archive/README.md" "$OUT/README-checklist.md"

(
  cd "$ROOT/docs/final-archive"
  zip -r "polka-ai-final.zip" "polka-ai-final" >/dev/null
)
echo "Built $ZIP"
ls -lh "$ZIP"
