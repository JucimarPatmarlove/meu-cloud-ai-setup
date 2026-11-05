#!/bin/bash
set -e

echo "=== Configuração do FreeLLMAPI para Claude Code ==="
echo "⏭️ A saltar validação do FreeLLMAPI (será configurado no browser)"

# Instalar o FreeLLMAPI se não existir
if ! command -v freellmapi &> /dev/null; then
  echo "📦 A instalar FreeLLMAPI..."
  npm install -g freellmapi
fi

echo "✅ FreeLLMAPI pronto. Acede a http://127.0.0.1:3002 para configurar as tuas chaves."