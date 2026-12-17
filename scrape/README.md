# /scrape — Web Scraping CLI

**Extrai dados de sites renderizados por JavaScript para CSV usando Playwright.**

## Instalação rápida

O script já está pronto em `~/.claude/skills/scrape/scripts/scrape.mjs`. Adicione ao PATH ou use o caminho completo.

## Uso

```bash
scrape <url> --selector "css" [--opcoes]

# Exemplo: cotas do site
scrape https://quotes.toscrape.com --selector "span.text" --out quotes.csv
```

## Opções

| Flag | PADRÃO | Descrição |
|------|--------|-----------|
| `--selector` | (obrigatório) | Seletor CSS dos elementos |
| `--attr` | innerText | Atributo HTML a extrair (`href`, `src`, `title`, etc) |
| `--out` | `scrape.csv` | Ficheiro de output |
| `--wait` | `0` | ms extras para aguardar JS |
| `--scroll` | - | Scroll automático (lazy-load) |
| `--seletor` | - | Variante em português |

## Exemplos práticos

```bash
# Títulos de produtos de livros
node scrape.mjs https://books.toscrape.com --selector "article h3 a" --attr title --out livros.csv

# Preços de produtos
scrape https://books.toscrape.com --selector ".price_color" --out precos.csv

# URLs de posts (extrai href)
scrape https://quotes.toscrape.com --selector "div.quote > span > small" --attr class --out autores.csv

# Scroll para carregar mais itens (ex: Instagram-like)
scrape https://site.com --selector ".item" --scroll --wait 3000 --out tudo.csv
```

## Saída

CSV com duas colunas: `url,value`

```csv
url,value
"https://quotes.toscrape.com","Citação aqui"
```

## Requisitos

- Node.js (v14+)
- Playwright instalado (`npm install playwright` ou usar node_modules do projeto)

## Como executar

```bash
# Usar do projeto (já tem playwright)
cd /home/kali/meu-cloud-ai-setup
node ~/.claude/skills/scrape/scripts/scrape.mjs ...

# Ou instalar globalmente
npm install -g playwright
```
