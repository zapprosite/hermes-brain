# Hermes Brain

Hermes Brain e a memoria global e mural de contexto do homelab/IA.

## O que e

- indice de fontes canonicas
- decisoes cross-PC
- mural Fase 1 e Fase 2
- registries globais
- runbooks globais
- memoria GPT Web para agentes e conectores

## O que nao e

- runtime
- backup
- substituto de `PC1-AI-VISION`
- substituto de `PC2-AI-VISION`
- substituto de `/srv/apps/homelab-context`

## Fontes relacionadas

- `PC1-AI-VISION` = state repo sanitizado do PC1
- `PC2-AI-VISION` = state repo sanitizado do PC2
- `/srv/apps/homelab-context` = fonte canonica do MCP/Aider-like e context engine

## Papel do Hermes Brain

- consolidar contexto global sem copiar tudo
- apontar para fontes canonicas
- registrar decisoes e riscos cross-PC
- servir como ponto inicial de leitura para GPT Web e agentes

## Limites

- Qdrant e Mem0 entram depois como recall semantico, nunca como fonte primaria
- MCP real entra depois via `homelab-context` read-only
- este repo nao deve reescrever PRD nem arquitetura do `homelab-context`

## Nous Hermes Agent

- Nous Hermes Agent sera o runtime consumidor futuro
- `hermes-brain` nao implementa agente
- `homelab-context` continua canonico
- Hermes Agent usara LiteLLM com `hermes-code`
- a adaptacao sera por `SOUL.md`, `AGENTS.md`, `MEMORY.md`, config e MCP read-only, nao por fork ou hack do harness inicialmente
