#!/usr/bin/env bash
# Menjalankan Live Leaderboard.
#
#   ./jalankan.sh            buka Panel Operator + Layar Proyektor
#   ./jalankan.sh operator   buka Panel Operator saja
#   ./jalankan.sh proyektor  buka Layar Proyektor saja
#   ./jalankan.sh demo       buka tampilan demo (data contoh)

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILE="$DIR/index.html"
if [ ! -f "$FILE" ]; then
  echo "index.html tidak ditemukan di: $DIR" >&2
  exit 1
fi
URL="file://${FILE// /%20}"
MODE="${1:-semua}"

case "$MODE" in
  semua|operator|proyektor|demo) ;;
  *) echo "Pilihan tidak dikenal: $MODE (pakai: semua | operator | proyektor | demo)" >&2; exit 1 ;;
esac

# Cari browser berbasis Chromium (paling bagus untuk mode layar proyektor).
BROWSER=""
for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge microsoft-edge-stable brave-browser; do
  if command -v "$b" >/dev/null 2>&1; then BROWSER="$b"; break; fi
done

launch() { nohup "$@" >/dev/null 2>&1 & disown; }

if [ -n "$BROWSER" ]; then
  # Panel operator: jendela biasa. Layar proyektor: jendela "app" tanpa address bar.
  open_operator()  { launch "$BROWSER" --new-window "$URL#admin"; }
  open_projector() { launch "$BROWSER" --new-window --window-size=1280,720 --app="$URL#$1"; }
elif command -v firefox >/dev/null 2>&1; then
  BROWSER="firefox"
  open_operator()  { launch firefox --new-window "$URL#admin"; }
  open_projector() { launch firefox --new-window "$URL#$1"; }
else
  echo "Chrome/Chromium/Edge/Firefox tidak ditemukan, membuka dengan browser bawaan..."
  launch xdg-open "$FILE"
  exit 0
fi

echo "Membuka Live Leaderboard dengan $BROWSER ..."
case "$MODE" in
  semua)
    open_operator
    sleep 1.5
    open_projector display
    echo
    echo "✔ Panel Operator dan Layar Proyektor sudah dibuka."
    echo "  → Seret jendela Layar Proyektor ke layar proyektor, lalu tekan F untuk layar penuh."
    ;;
  operator)  open_operator;          echo "✔ Panel Operator dibuka." ;;
  proyektor) open_projector display; echo "✔ Layar Proyektor dibuka. Tekan F untuk layar penuh." ;;
  demo)      open_projector demo;    echo "✔ Mode demo dibuka. Tekan F untuk layar penuh." ;;
esac
