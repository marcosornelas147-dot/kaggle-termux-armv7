# Kaggle CLI no Termux (ARMv7)

Instalador simples para Android/Termux. O Kaggle CLI é um pacote Python; não é necessário compilar um binário nativo. O pip pode compilar dependências caso não exista wheel compatível com a versão de Python/arquitetura instalada.

## Instalar

```bash
pkg install -y git
git clone https://github.com/marcosornelas147-dot/kaggle-termux-armv7.git
cd kaggle-termux-armv7
bash install.sh
```

## Configurar API

1. Entre em https://www.kaggle.com/
2. Abra Settings > API > Create New Token.
3. Salve o arquivo baixado como `~/.kaggle/kaggle.json`.
4. Execute:

```bash
chmod 600 ~/.kaggle/kaggle.json
kaggle competitions list
```

**Segurança:** nunca envie `kaggle.json` para o GitHub. Ele contém uma chave privada da sua conta.

## Diagnóstico

```bash
python --version
python -m pip --version
uname -m
kaggle --version
```
