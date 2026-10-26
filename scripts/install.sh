#!/bin/bash
set -e

echo "🚀 A instalar o Cloud AI Setup..."

if ! command -v node &> /dev/null; then
  echo "❌ Node.js não encontrado. Instala o Node.js >= 20.18 primeiro."
  exit 1
fi

bash scripts/setup-freellmapi.sh
bash scripts/setup-rtk.sh

if [ ! -f ~/.claude/settings.json ]; then
  mkdir -p ~/.claude
  cp configs/settings.json.template ~/.claude/settings.json
  echo "⚠️  Edita ~/.claude/settings.json e coloca a tua chave real."
fi

if ! grep -q "ANTHROPIC_BASE_URL" ~/.zshrc; then
  cat configs/zshrc.append >> ~/.zshrc
  echo "✅ Linhas adicionadas ao .zshrc."
fi

read -p "Queres instalar as skills do Matt Pocock? (s/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Ss]$ ]]; then
  npx skills@latest add mattpocock/skills
fi

echo "🎉 Setup concluído! Abre um novo terminal e corre 'claude'."
