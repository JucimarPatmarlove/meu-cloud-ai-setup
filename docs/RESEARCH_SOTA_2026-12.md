# Estado da Arte (SOTA) - Dezembro de 2026

**Data de Publicação:** 03 de Dezembro de 2026  
**Âmbito:** Análise comparativa e técnica de fontes primárias (GitHub, Hugging Face, Documentação Oficial) em 4 áreas-chave para automação e engenharia em Kali Linux com agentes LLM.

---

## 1. Agentes de Código Open-Source vs Claude Code

| Ferramenta | Estado | Benefício Único vs Claude Code | Fonte |
| :--- | :--- | :--- | :--- |
| **OpenCode** (AnomalyCo) | v2.4.4 (Ativo - Dez 2026) | Arquitetura nativa desacoplada e modular focada em terminais com suporte a plugins leves e execução paralela. | [AnomalyCo/opencode](https://github.com/anomalyco/opencode) |
| **OpenAI Codex CLI** | v0.175.0-alpha.15 (Dez 2026) | Integração ultra-otimizada com o ecossistema OpenAI e execução sandboxizada de baixo overhead em Rust. | [openai/codex](https://github.com/openai/codex) |
| **Google Gemini CLI** | v0.73.0 (Dez 2026) | Janela de contexto massiva nativa (1M+ tokens) e análise multimodal direta no terminal. | [google-gemini/gemini-cli](https://github.com/google-gemini/gemini-cli) |
| **Aider** | v0.86.3.dev (Mai/Jun 2026) | Git-driven workflow robusto com commits automáticos atômicos por tarefa e edição síncrona de múltiplos arquivos. | [Aider-AI/aider](https://github.com/Aider-AI/aider) |
| **Cline** | v4.1.28 / SDK v0.2.2 (Nov 2026) | Agente autônomo baseado em IDE/Extensão com aprovação granular passo a passo de comandos e navegador integrado. | [cline/cline](https://github.com/cline/cline) |

### Análise de Compatibilidade com Gateways Locais
Todas as ferramentas listadas acima suportam configuração de endpoints compatíveis com a API OpenAI (variáveis de ambiente como `OPENAI_API_BASE` ou URLs customizadas), permitindo o roteamento direto através do gateway local FreeLLMAPI (`http://127.0.0.1:3002`). O **OpenCode** destaca-se pela facilidade de reconfiguração de provedor e zero telemetria estrita.

---

## 2. Ferramentas de Segurança para Kali Linux e LLMs Locais

| Ferramenta | Estado | Benefício Único vs Claude Code | Fonte |
| :--- | :--- | :--- | :--- |
| **Claude-Red** (SnailSploit) | v1.0 (Nov 2026 - 11.8k ⭐) | Biblioteca estruturada de competências ofensivas (*skills*) prontas para injetar metodologia expert em agentes de IA. | [SnailSploit/Claude-Red](https://github.com/SnailSploit/Claude-Red) |
| **RedTeam-Tools** (A-poc) | Ativo (Abr 2026 - 10.7k ⭐) | Inventário massivo e centralizado de scripts e técnicas de Red Team / Testes de Intrusão. | [A-poc/RedTeam-Tools](https://github.com/A-poc/RedTeam-Tools) |
| **RedCell / Redamon** | Ativo (Dez 2026) | Plataformas autônomas de agentes de IA para execução de loops OODA de pentesting automatizado em ambientes Linux. | [samugit83/redamon](https://github.com/samugit83/redamon) |
| **Kali & LLM (Ollama + 5ire)** | Lançamento Oficial (Mar 2026) | Integração oficial da distribuição Kali Linux para execução 100% local e offline de modelos de segurança via Ollama. | [Kali Linux Blog](https://www.kali.org/blog/) |

### Panorama de Segurança Local
Ferramentas baseadas em LLMs locais para pentesting (como PentestGPT e SecGPT) evoluíram para abordagens baseadas em agentes OODA (como o *vulnerator-ai*). A integração nativa do Kali Linux 2026 via Ollama permite auditorias sem vazamento de dados corporativos ou dependência de APIs externas.

---

## 3. Frameworks de Automação de Vídeo e YouTube (2025–2026)

| Ferramenta | Estado | Benefício Único vs Claude Code | Fonte |
| :--- | :--- | :--- | :--- |
| **MoneyPrinterTurbo** | v3.x (Dez 2026 - 147k ⭐) | Pipeline end-to-end em Python que automatiza roteiro, voz (Edge-TTS), legendas dinâmicas e montagem FFmpeg em 1 clique. | [harry0703/MoneyPrinterTurbo](https://github.com/harry0703/MoneyPrinterTurbo) |
| **yt-dlp** | v2026.11.23 (Nov 2026) | O padrão ouro inquestionável para extração e download de streams, contornando alterações anti-bot do YouTube em tempo real. | [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) |
| **faster-whisper / whisperX** | v1.2.1 / v3.8.6 (Nov 2026) | Transcrição e alinhamento de áudio 4x mais rápido via CTranslate2, ideal para extração automática de cortes (*shorts*). | [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) |
| **NeonClipping / Cutawan** | Ativo (Nov 2026) | Ferramentas locais de corte automático de vídeos longos em formato vertical 9:16 com legendas legendadas por IA. | [iamajmeena/neonclipping](https://github.com/iamajmeena/neonclipping) |

### Limitações de Quota da YouTube API
* **Cota Padrão:** Novos projetos recebem um limite rígido de **10.000 unidades/dia**.
* **Custo de Upload:** Cada upload de vídeo consome **1.600 unidades** (permitindo no máximo ~6 uploads diários por projeto).
* **Mitigação Lean:** Utilizar scripts de agendamento em lote com rotação de múltiplos projetos GCP ou ferramentas dedicadas de upload em segundo plano.

---

## 4. LLMs Open-Source Compatíveis com Gateway OpenAI

| Modelo / Família | Tamanho / Variantes | Licença | Suporte a API Gratuita (Groq / OpenRouter / AI Studio) | Janela de Contexto | Fonte / Modelo Base |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **DeepSeek V4.1-Flash / Pro** | Flash / Pro | MIT | Suporte total em gateways compatíveis (OpenRouter / FreeLLMAPI) | 1M tokens | [DeepSeek HF](https://huggingface.co/deepseek-ai) |
| **Qwen 3.8 / 3.6** | 0.6B a 95B (FP8 / Base) | Apache-2.0 | Disponível na Groq (`qwen/qwen3.8-27b`) e OpenRouter | 32k – 128k+ | [Qwen HF](https://huggingface.co/Qwen) |
| **NVIDIA Nemotron 3 / 3.5** | Nano (30B) a Ultra (550B) | License: other (Commercial permissible with terms) | Disponível via NVIDIA NIM / endpoints dedicados | 64k – 128k | [NVIDIA HF](https://huggingface.co/nvidia) |
| **Meta Llama 4 (Scout / Maverick)** | 17B (128E / 16E) | Llama 4 Community License | Integrado em provedores comerciais e self-hosted | 128k | [Meta Llama 4 HF](https://huggingface.co/meta-llama) |
| **Zhipu GLM-5.3** | Flash / BF16 | License: other | Disponível via API proprietária e gateways | 128k | [zai-org HF](https://huggingface.co/zai-org) |
| **Moonshot Kimi K3 / K2.5** | Modelos Lineares / Código | License: other | Foco no mercado asiático, APIs de alta velocidade | 200k+ | [Moonshot AI HF](https://huggingface.co/moonshotai) |

---

## Classificação Lean

* **OpenCode / Aider:** ✅ Vale a pena (complementam o terminal com git-commits atômicos e modularidade).
* **Claude Code:** ✅ Vale a pena (mantido como o agente principal de desenvolvimento pelo suporte nativo a SDK e skills).
* **Claude-Red / RedTeam-Tools:** ✅ Vale a pena (adicionam skills ofensivas robustas para automação de segurança no Kali).
* **MoneyPrinterTurbo + faster-whisper + yt-dlp:** ✅ Vale a pena (stack imbatível e enxuta para automação de vídeos e shorts sem bloatware).
* **Qwen 3.8 & DeepSeek V4:** ✅ Vale a pena (excelente custo-benefício e suporte a contexto longo através do gateway local).
* **NVIDIA Nemotron 3 & GLM-5.3:** ⚠️ Testar isolado (exigem recursos de hardware consideráveis ou infraestrutura dedicada).
* **MoneyPrinter V1 original:** ❌ Ignorar (desatualizado face às arquiteturas turbo com TTS local e legendas dinâmicas).
