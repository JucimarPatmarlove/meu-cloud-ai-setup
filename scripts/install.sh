#!/bin/bash
set -e

export DEBIAN_FRONTEND=noninteractive

if [ "$EUID" -eq 0 ]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "🚀 A instalar o Cloud AI Setup (Debian/Ubuntu/Kali/WSL2)..."

# 1. Instalar dependências base
echo "🔎 A atualizar repositórios e instalar dependências base..."
$SUDO apt-get update -y
$SUDO apt-get install -y git curl python3 python3-pip python3-venv tzdata
$SUDO ln -fs /usr/share/zoneinfo/Etc/UTC /etc/localtime
$SUDO dpkg-reconfigure --frontend noninteractive tzdata || true

# 2. Instalar Node.js
if ! command -v node &> /dev/null; then
  echo "📦 A instalar Node.js 20..."
  curl -fsSL https://deb.nodesource.com/setup_20.x | $SUDO bash -
  $SUDO apt-get install -y nodejs
fi

# 3. Instalar Claude Code CLI
if ! command -v claude &> /dev/null; then
  echo "📦 A instalar Claude Code CLI..."
  $SUDO npm install -g @anthropic-ai/claude-code
fi

# 4. Configurar FreeLLMAPI
bash scripts/setup-freellmapi.sh || true

# 5. Instalar RTK
bash scripts/setup-rtk.sh || true

# 6. Criar ~/.claude e copiar settings template
mkdir -p ~/.claude
if [ ! -f ~/.claude/settings.json ]; then
  cp configs/settings.json.template ~/.claude/settings.json
  echo "⚠️  Edita ~/.claude/settings.json se necessário."
fi

# 7. Adicionar variáveis ao shell (.bashrc e .zshrc)
for RC_FILE in ~/.bashrc ~/.zshrc; do
  if [ -f "$RC_FILE" ]; then
    if ! grep -q "ANTHROPIC_BASE_URL" "$RC_FILE"; then
      cat configs/zshrc.append >> "$RC_FILE"
      echo "✅ Variáveis do FreeLLMAPI adicionadas ao $RC_FILE"
    fi
    if ! grep -q "HOME/.local/bin" "$RC_FILE"; then
      echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$RC_FILE"
      echo "✅ PATH para ~/.local/bin adicionado ao $RC_FILE"
    fi
  fi
done

# 8. Instalar plugins
bash scripts/setup-plugins.sh || true

# 9. Copiar regras globais
cp configs/CLAUDE.md ~/.claude/CLAUDE.md || true
echo "✅ Regras globais copiadas para ~/.claude/CLAUDE.md"

# 10. Clonar skills de cibersegurança (opcional)
if [ ! -d "skills-cyb" ]; then
  echo "🔐 A clonar Anthropic Cybersecurity Skills..."
  git clone https://github.com/mukul975/Anthropic-Cybersecurity-Skills.git skills-cyb || true
fi

# 11. Copiar templates
if [ -d "templates/.claude" ]; then
  mkdir -p ~/.claude-templates
  cp -r templates/.claude/* ~/.claude-templates/ 2>/dev/null || true
  echo "✅ Templates senior guardados em ~/.claude-templates"
fi

# 12. Aviso Final
echo ""
echo "⚠️  ATENÇÃO: O FreeLLMAPI foi instalado, mas precisa das suas próprias chaves de API para funcionar."
echo "1. Aceda a http://127.0.0.1:3002 (painel do FreeLLMAPI)."
echo "2. Crie uma conta gratuita nos provedores (ex: Google AI Studio, Groq)."
echo "3. Adicione as suas chaves no painel."
echo "4. O Claude Code já está apontado para o teu gateway local."
echo ""
echo "🎉 Setup concluído! Abre um novo terminal e corre 'claude'."
