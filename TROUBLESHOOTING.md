# Guia de Troubleshooting

Este documento regista os problemas encontrados e as suas soluções para referência futura.

---

## Problema 1: Erro EACCES ao instalar pacotes NPM globais

**Erro:** `EACCES: permission denied` ao executar `npm install -g <pacote>`

**Causa:** O NPM tenta escrever na pasta global do sistema (`/usr/local/lib/node_modules`) sem permissão de administrador.

**Solução:**
```bash
# Mudar o prefixo do NPM para a pasta do utilizador
mkdir -p ~/.npm-global
npm config set prefix '~/.npm-global'

# Adicionar ao PATH (adicionar ao ~/.bashrc, ~/.zshrc ou ~/.profile)
export PATH=~/.npm-global/bin:$PATH

# Recarregar o shell
source ~/.zshrc
```

**Verificação:**
```bash
npm config get prefix  # Deve mostrar /home/kali/.npm-global
```

---

## Problema 2: Erro 403: access_denied no Google Cloud (OAuth)

**Erro:** `Error 403: access_denied` ao tentar autenticar com OAuth do Google.

**Causa:** O projeto Google Cloud está associado a uma Organização (Workspace/Enterprise) que restringe o acesso a utilizadores externos.

**Solução:**
1. Criar um **novo projeto** no Google Cloud Console **sem Organização** ("Sem Organização")
2. Ativar a **YouTube Data API v3** nesse projeto
3. Configurar o **Ecrã de Consentimento OAuth** (External)
4. Adicionar o seu e-mail em **"Usuários de Teste"** (Test Users)
5. Criar credenciais OAuth 2.0 (Client ID / Client Secret)
6. Usar essas credenciais no novo projeto

**Nota:** Projetos em organizações requerem verificação de domínio ou configuração de Workspace — evite se for uso pessoal.

---

## Problema 3: Aviso do Docker "health endpoint didn't answer within 60s"

**Aviso:** `health endpoint didn't answer within 60s` ao fazer `docker compose up`

**Causa:** Falso alarme. O container demora a arrancar (especialmente se o PC estiver sobrecarregado ou a compilar dependências).

**Solução:**
1. Não cancelar — aguardar mais tempo
2. Verificar os logs em tempo real:
   ```bash
   docker compose logs -f
   ```
3. Confirmar que a aplicação está a ouvir na porta esperada (ex: 3002):
   ```bash
   docker compose exec <serviço> netstat -tlnp | grep 3002
   # ou
   curl http://localhost:3002/health
   ```

**Dica:** Se o healthcheck falhar consistentemente, aumentar o `start_period` no `docker-compose.yml`:
```yaml
healthcheck:
  test: ["CMD", "curl", "-f", "http://localhost:3002/health"]
  interval: 30s
  timeout: 10s
  retries: 3
  start_period: 120s  # Aumentar para 2 minutos
```

---

## Problema 4: Erro 502 no Claude Code (FreeLLMAPI)

**Erro:** `502 Bad Gateway` ao usar o Claude Code via FreeLLMAPI.

**Causa:** O gateway (proxy) foi abaixo ou perdeu a ligação ao backend.

**Solução:**
```bash
# Reiniciar o Docker Compose
docker compose restart

# Verificar se os containers estão ativos
docker compose ps

# Ver logs se persistir
docker compose logs -f
```

**Prevenção:** Configurar `restart: unless-stopped` no `docker-compose.yml` para auto-recovery.

---

## Problema 5: O PC "morre" ou congela ao gerar vídeos

**Sintoma:** Sistema trava, congela ou reinicia durante geração de vídeo (MoviePy, FFmpeg, etc.)

**Causa:** **OOM (Out of Memory)** — RAM esgotada. Gerar roteiro + áudio + vídeo simultaneamente consome toda a memória.

**Solução:** **Dividir em 3 passos sequenciais** (nunca num único comando):
```bash
# Passo 1: Gerar apenas o roteiro
# Passo 2: Gerar apenas o áudio (TTS)
# Passo 3: Renderizar o vídeo (fechar navegador e apps pesadas antes)
```

**Dicas extra:**
- Fechar navegador, VS Code e outras apps pesadas durante a renderização
- Usar `htop` ou `free -h` para monitorizar RAM
- Considerar `swap` se tiver disco SSD:
  ```bash
  sudo fallocate -l 8G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  ```

---

## Problema 6: Comando `sudo -E: command not found` em scripts Bash

**Erro:** `sudo: -E: command not found` ou similar dentro de containers Docker.

**Causa:** O script usou `sudo -E` (preservar variáveis de ambiente) numa máquina/container onde **não existe `sudo`** (comum em containers Docker que correm como root).

**Solução:** Remover o `-E` do comando `sudo`:
```bash
# Errado (dentro de container sem sudo)
sudo -E npm install

# Correto
npm install
# ou, se precisar mesmo de root (já é root no container):
npm install
```

**Regra:** Dentro de containers Docker, **não use `sudo`** — já está a correr como root.

---

## Referências Rápidas

| Comando | Uso |
|---------|-----|
| `docker compose logs -f` | Ver logs em tempo real |
| `docker compose ps` | Estado dos containers |
| `docker compose restart` | Reiniciar serviços |
| `htop` | Monitorizar CPU/RAM |
| `free -h` | Ver memória livre |
| `npm config get prefix` | Ver prefixo NPM global |

---

*Documentado em: 2026-11-21*
*Projeto: meu-cloud-ai-setup*