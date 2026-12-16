#!/usr/bin/env bash
# Instalador de la skill "centro-operaciones-setter" (Mac / Linux)
# Uso:  bash instalar.sh              -> solo la skill
#       bash instalar.sh --con-estudio -> skill + herramientas del estudio de mercado
set -euo pipefail
RAIZ="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills/centro-operaciones-setter"
mkdir -p "$HOME/.claude/skills"
rm -rf "$DEST"
cp -R "$RAIZ/skills/centro-operaciones-setter" "$DEST"
echo "OK  Skill instalada en $DEST"

[ "${1:-}" = "--con-estudio" ] || { echo "Listo. (Para el estudio de mercado vuelve a correrlo con --con-estudio)"; exit 0; }

if ! command -v ffmpeg >/dev/null; then
  if command -v brew >/dev/null; then brew install ffmpeg
  elif command -v apt-get >/dev/null; then sudo apt-get install -y ffmpeg
  else echo "Instala ffmpeg y vuelve a correr el instalador"; exit 1; fi
fi
command -v python3 >/dev/null || { echo "Instala Python 3.10 o más nuevo y vuelve a correr el instalador"; exit 1; }
TOOLS="$HOME/.claude/tools/video-analisis"
[ -x "$TOOLS/bin/python" ] || python3 -m venv "$TOOLS"
"$TOOLS/bin/python" -m pip install --upgrade pip
"$TOOLS/bin/python" -m pip install -r "$RAIZ/requirements.txt"
"$TOOLS/bin/python" -c "import faster_whisper, scenedetect, cv2, librosa; print('OK  Herramientas del estudio de mercado listas')"
