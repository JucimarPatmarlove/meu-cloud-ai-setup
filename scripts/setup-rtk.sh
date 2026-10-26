#!/bin/bash
set -e

echo "=== Instalação do RTK (Rust Token Killer) ==="

if ! command -v rtk &> /dev/null; then
  curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/master/install.sh | sh
fi

rtk init --global

echo "✅ RTK instalado e hook registado. Reinicia o Claude Code para ativar."
