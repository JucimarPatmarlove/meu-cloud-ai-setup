
#!/bin/bash
set -e

echo "🚀 A instalar o Cloud AI Setup..."

if ! command -v node &> /dev/null; then
  echo "❌ Node.js não encontrado. Instala o Node.js >= 20.18 primeiro."
  exit 1
fi

# 1. Configurar FreeLLMAPI
bash scripts/setup-freellmapi.sh

# 2. Instalar RTK
bash scripts/setup-rtk.sh

# 3. Copiar o template do settings.json (se ainda não existir)
if [ ! -f ~/.claude/settings.json ]; then
  mkdir -p ~/.claude
  cp configs/settings.json.template ~/.claude/settings.json
  echo "⚠️  Edita ~/.claude/settings.json e coloca a tua chave real."
fi

# 4. Adicionar as linhas ao .zshrc
if ! grep -q "ANTHROPIC_BASE_URL" ~/.zshrc; then
  cat configs/zshrc.append >> ~/.zshrc
  echo "✅ Linhas adicionadas ao .zshrc."
fi

# 5. Instalar Plugins
bash scripts/setup-plugins.sh

echo "=== A instalar plugins do Claude Code ==="
claude plugins install ponytail || true
claude plugins install superpowers || true

# 6. Copiar regras globais (TDD + Token Economy) para ~/.claude/CLAUDE.md
cp configs/CLAUDE.md ~/.claude/CLAUDE.md
echo "✅ Regras globais copiadas para ~/.claude/CLAUDE.md"

echo "🎉 Setup concluído! Abre um novo terminal e corre 'claude'."

# 6. Copiar templates de regras e hooks (para o projeto atual)
if [ -d "templates/.claude" ]; then
  cp -r templates/.claude ~/.claude-templates 2>/dev/null || true
  echo "✅ Templates sênior guardados em ~/.claude-templates"
fi
