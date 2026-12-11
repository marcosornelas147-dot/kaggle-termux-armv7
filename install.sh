#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

echo "== Kaggle CLI para Termux ARMv7 =="
if [ -z "${PREFIX:-}" ] || [ ! -d "$PREFIX" ]; then
  echo "Execute este instalador dentro do Termux." >&2
  exit 1
fi

pkg update -y
pkg install -y python git curl

# Kaggle 2.2.5 funciona no Python Android do Termux. O limite do
# jsonschema evita rpds-py, cuja compilação Rust não reconhece armv8l.
echo "Instalando Kaggle CLI com dependências compatíveis com Android..."
python -m pip install --prefer-binary "kaggle==2.2.5" "jsonschema<4.18" six

echo
echo "== Verificação =="
kaggle --version
kaggle --help >/dev/null
echo "Kaggle CLI instalado e comando de ajuda testado."
echo "Para autenticar, execute: kaggle auth login"
echo "Ou configure KAGGLE_API_TOKEN com seu token da página Settings > API."
