# Nous Hermes Agent

## Papel no nosso stack

- runtime, console e agente consumidor
- usa skills, memoria operacional curta, contexto e MCP
- nao e fonte canonica do MCP/Aider-like
- nao substitui `/srv/apps/homelab-context`
- nao substitui `PC1-AI-VISION` nem `PC2-AI-VISION`

## Fontes oficiais

- https://hermes-agent.nousresearch.com/
- https://github.com/NousResearch/hermes-agent

## Como sera usado

- modelo local via LiteLLM no PC1
- `base_url`: `http://127.0.0.1:4018/v1`
- `model`: `hermes-code`
- custom endpoint OpenAI-compatible
- `HERMES_HOME` isolado por instancia futura
- `SOUL.md` define comportamento global
- `AGENTS.md` define contexto por projeto
- `MEMORY.md` e `USER.md` guardam apenas memoria curta
- `homelab-context` fornece contexto canonico Fase 1 e Fase 2
- MCP v1 sera read-only depois
- Qdrant, Mem0, OpenViking e Holographic sao fases posteriores

## Regras

- nao usar YOLO ou approvals off
- nao usar gateway publico
- nao acessar secrets
- nao executar P0 sem gate humano
- nao duplicar PRD nem arquitetura do `homelab-context`
