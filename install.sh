#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
echo "== Kaggle CLI para Termux =="
if [ -z "${PREFIX:-}" ] || [ ! -d "$PREFIX" ]; then
  echo "Execute este instalador dentro do Termux." >&2
  exit 1
fi
pkg update -y
pkg install -y python git curl
python -m pip install --upgrade pip setuptools wheel
echo "Instalando Kaggle CLI (preferindo wheels binários)..."
python -m pip install --prefer-binary kaggle
echo
kaggle --version
echo "Instalado. Configure ~/.kaggle/kaggle.json com suas credenciais."
echo "No site Kaggle: Settings > API > Create New Token."
mkdir -p "$HOME/.kaggle"
chmod 700 "$HOME/.kaggle"
