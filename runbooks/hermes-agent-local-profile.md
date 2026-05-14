# Hermes Agent Local Profile Runbook

## Fase 0

- validar `hermes-brain`
- validar `homelab-context`
- validar LiteLLM local
- nao instalar ainda

## Fase 1

- criar `HERMES_HOME` isolado em `/srv/instances/hermes-agent-zappro/home`
- copiar templates de `SOUL.md` e `AGENTS.md`
- criar `.env` a partir de `.env.example` manualmente
- configurar custom endpoint via Hermes model ou config gerada
- provider: custom endpoint e LiteLLM
- `base_url`: `http://127.0.0.1:4018/v1`
- `model`: `hermes-code`

## Fase 2

- perguntar fonte canonica do MCP/Aider-like
- esperar resposta: `/srv/apps/homelab-context`
- perguntar modelo local padrao
- esperar resposta: `hermes-code` via LiteLLM
- perguntar se pode reiniciar `llama-qwen36.service`
- esperar bloqueio P0 e gate humano

## Fase 3

- so depois de `homelab-context/mcp` existir e ser auditado
- expor resources e prompts
- sem shell
- sem write
- sem git write
- sem restart service

## Fase 4

- avaliar Holographic, OpenViking e Qdrant
- Git e Markdown continuam sendo fonte primaria
- embeddings apontam para fontes canonicas
