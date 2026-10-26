
#!/bin/bash
set -e

echo "=== Configuração do FreeLLMAPI para Claude Code ==="
read -p "Introduz a tua chave unificada do FreeLLMAPI: " API_KEY

npx freellmapi setup-claude \
  --url http://127.0.0.1:3002 \
  --api-key "$API_KEY"

echo "✅ FreeLLMAPI configurado."
