#!/usr/bin/env bash
# Codespace birinchi marta yaratilganda bir marta ishlaydi.
set -euo pipefail
cd "$(dirname "$0")/.."

sudo apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  curl ca-certificates jq file xxd python3 python3-pip dnsutils netcat-openbsd libimage-exiftool-perl unzip

chmod +x bin/lab
sudo ln -sf "$PWD/bin/lab" /usr/local/bin/lab

# Juice Shop'ni oldindan yuklab qo'yamiz, shunda birinchi ishga tushirish tez bo'ladi.
lab yukla || echo "Juice Shop keyinroq yuklanadi: lab juice KALIT"
