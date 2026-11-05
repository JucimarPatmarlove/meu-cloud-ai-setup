# Meu Cloud AI Setup

Setup reprodutível para o meu ambiente de IA (Claude Code + FreeLLMAPI + RTK + skills).

## Pré-requisitos
- Sistema Operativo: Linux Debian/Ubuntu/Kali/WSL2
- Node.js >= 20.18
- Git
- (Opcional) GitHub CLI (gh)

> **Windows**: Instale obrigatoriamente WSL2 com Ubuntu e execute o script lá dentro. A arquitetura de plugins e skills do Claude Code não é nativa no Windows.

## Instalação
1. Clona este repositório:
   ```bash
   git clone https://github.com/JucimarPatmarlove/meu-cloud-ai-setup.git
   cd meu-cloud-ai-setup
   ```
2. Executa o instalador:
   ```bash
   bash scripts/install.sh
   ```
3. **Configura as tuas chaves de API**:
   - Acede a [http://127.0.0.1:3002](http://127.0.0.1:3002) (painel do FreeLLMAPI)
   - Cria uma conta gratuita nos provedores que pretendes usar (ex: Google AI Studio, Groq)
   - Adiciona as tuas chaves no painel. O script não pede nem guarda as tuas chaves.
4. Edita `~/.claude/settings.json` e confirma que o gateway está apontado para o teu local.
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
- **Nunca** versões chaves ou segredos.
- O `.gitignore` exclui ficheiros sensíveis como `.env`, `*.db`, `*.sqlite` e `credentials.json`.
- O template `settings.json.template` não contém a chave real.

## Notas
- Skills de Cibersegurança (`skills-cyb`) são clonadas automaticamente pelo script mas ficam fora do repositório por questões de tamanho.
