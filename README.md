# Kaggle CLI no Termux (Android ARMv7)

Instalador testado no Termux com Python 3.14.10 em Android ARMv7/armeabi-v7a.

O Kaggle CLI é Python puro, mas algumas dependências recentes tentam compilar extensões incompatíveis com a arquitetura identificada pelo Android (`armv8l`). A instalação usa Kaggle CLI 2.2.5 e `jsonschema<4.18` para evitar `rpds-py`; também instala `six`, exigido pelo código do Kaggle.

## Instalar

```bash
pkg install -y git
git clone https://github.com/marcosornelas147-dot/kaggle-termux-armv7.git
cd kaggle-termux-armv7
bash install.sh
```

## Autenticar

Use o login OAuth recomendado:

```bash
kaggle auth login
```

Ou gere um token em https://www.kaggle.com/settings/api e configure:

```bash
export KAGGLE_API_TOKEN='SEU_TOKEN'
```

Para manter a variável entre sessões, adicione o `export` ao `~/.bashrc`.

## Testar

```bash
kaggle --version
kaggle --help
kaggle datasets list
```

## Diagnóstico

```bash
python --version
python -m pip --version
uname -m
kaggle --version
```

**Importante:** o workflow GitHub Actions deste repositório gera wheels para Linux ARMv7/glibc/Python 3.11. Esse artifact não é compatível diretamente com o Python Android/Bionic do Termux. Para Termux, use `install.sh`.

**Segurança:** nunca publique seu token Kaggle no GitHub nem compartilhe em chats.
