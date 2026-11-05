#!/bin/bash
set -e

echo "🚀 A instalar o Cloud AI Setup (Debian/Ubuntu/Kali/WSL2)..."

# 1. Verificar dependências base
echo "🔎 Verificando dependências..."
DEPS=(git curl node python3 npm)
for d in "${DEPS[@]}"; do
  if ! command -v $d &> /dev/null; then
    echo "❌ $d não encontrado. Instala antes de continuar."
    exit 1
  fi
done
echo "✅ Dependências OK"

# 2. Configurar FreeLLMAPI
bash scripts/setup-freellmapi.sh

# 3. Instalar RTK
bash scripts/setup-rtk.sh

# 4. Criar ~/.claude e copiar settings template
mkdir -p ~/.claude
if [ ! -f ~/.claude/settings.json ]; then
  cp configs/settings.json.template ~/.claude/settings.json
  echo "⚠️  Edita ~/.claude/settings.json e coloca a tua chave real do FreeLLMAPI."
fi

# 5. Adicionar variáveis ao shell
if [ -f ~/.zshrc ]; then
  if ! grep -q "ANTHROPIC_BASE_URL" ~/.zshrc; then
    cat configs/zshrc.append >> ~/.zshrc
    echo "✅ Linhas adicionadas ao ~/.zshrc"
  fi
else
  echo "ℹ️  ~/.zshrc não encontrado. Ignorando."
fi

# 6. Instalar plugins via script
bash scripts/setup-plugins.sh

# 7. Instalar plugins do Claude Code
echo "=== Instalando plugins do Claude Code ==="
claude plugins install ponytail || true
claude plugins install superpowers || true

# 8. Copiar regras globais
cp configs/CLAUDE.md ~/.claude/CLAUDE.md
echo "✅ Regras globais copiadas para ~/.claude/CLAUDE.md"

# 9. Clonar skills de cibersegurança (opcional)
if [ ! -d "skills-cyb" ]; then
  echo "🔐 A clonar Anthropic Cybersecurity Skills..."
  git clone https://github.com/mukul975/Anthropic-Cybersecurity-Skills.git skills-cyb || true
fi

# 10. Copiar templates
if [ -d "templates/.claude" ]; then
  mkdir -p ~/.claude-templates
  cp -r templates/.claude/* ~/.claude-templates/ 2>/dev/null || true
  echo "✅ Templates senior guardados em ~/.claude-templates"
fi

echo "🎉 Setup concluído! Abre um novo terminal e corre 'claude'."
