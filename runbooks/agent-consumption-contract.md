# Agent Consumption Contract

Este contrato descreve como cada consumidor usa o core global de contexto, MCP, skills e hooks.

## GPT Web

- le `hermes-brain`
- decide, resume e gera prompts

## Codex CLI

- executa por prompt ou `pipeline.json`
- usa contexto, skills e hooks como contrato de execucao

## OpenCode

- edita com contexto compartilhado
- consome os mesmos contratos globais

## Hermes Agent

- runtime consumidor com `SOUL.md`, `AGENTS.md` e `MEMORY`
- deve consumir o mesmo catalogo global

## Claude Code

- consumidor opcional
- usa os mesmos contratos, nao um catalogo paralelo

## Regras comuns

- todos respeitam Fase 1 e Fase 2
- todos respeitam skills globais
- todos respeitam hooks globais
- P0 sempre exige gate humano
