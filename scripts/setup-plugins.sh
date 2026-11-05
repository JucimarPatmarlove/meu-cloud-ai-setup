#!/bin/bash
set -e

echo "=== A instalar os plugins do Claude Code ==="

# Adicionar o marketplace oficial da Anthropic
claude plugins marketplace add https://plugins.anthropic.com || true

# Instalar o plugin oficial do Matt Pocock
claude plugins install mattpocock-skills || true

# Instalar plugins adicionais
claude plugins install ponytail || true
claude plugins install superpowers || true

echo "✅ Plugins configurados."