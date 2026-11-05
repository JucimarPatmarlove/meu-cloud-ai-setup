# Meu Cloud AI Setup

Setup reprodutível para o meu ambiente de IA (Claude Code + FreeLLMAPI + RTK + skills).

## Pré-requisitos
- Sistema Operativo: Linux Debian/Ubuntu/Kali/WSL2
- Node.js >= 20.18
- Git
- (Opcional) GitHub CLI (gh)

> **Windows**: Instale obrigatoriamente WSL2 com Ubuntu e execute o script dentro do WSL2. A arquitetura de plugins e skills do Claude Code não é nativa no Windows.

## Instalação noutro PC
1. Clona este repositório:
   ```bash
   git clone https://github.com/JucimarPatmarlove/meu-cloud-ai-setup.git
   cd meu-cloud-ai-setup
   ```
2. Executa o instalador:
   ```bash
   bash scripts/install.sh
   ```
3. Quando pedir, introduz a tua chave unificada do FreeLLMAPI.
4. Edita `~/.claude/settings.json` e confirma que a chave está correta.
5. Abre um novo terminal e corre:
   ```bash
   claude
   ```

## O que este setup inclui
- FreeLLMAPI: Gateway local que agrega modelos gratuitos.
- RTK: Hook que comprime comandos Bash para poupar tokens.
- Skills do Matt Pocock: Instaladas via npx skills (TDD, Prototype, Grilling, Code Review, PR).
- **Ponytail**: Reduz o código gerado e os tokens de saída.
- **Superpowers**: Força o fluxo de TDD e debugging.
- CLAUDE.md global: Regras base para todas as sessões + **TDD Workflow** + **Token Economy Mode**.

## Segurança
- Nunca versiones chaves ou segredos.
- O .gitignore exclui ficheiros sensíveis.
- O template settings.json.template não contém a chave real.

## Notas
- Skills de Cibersegurança (`skills-cyb`) são clonadas automaticamente pelo script mas ficam fora do repositório por questões de tamanho.
