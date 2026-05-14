# Start Here

Arquivo inicial obrigatorio para qualquer agente.

## Visao rapida

- PC1 e o servidor principal do homelab
- PC2 e a workstation e AI Cockpit
- `homelab-context` e o context engine canonico
- `hermes-brain` e memoria global, mural e indice
- `PC1-AI-VISION` e `PC2-AI-VISION` sao state repos sanitizados

## PC1

- runtime real em `/srv`
- Qwen local em `127.0.0.1:8001`
- LiteLLM local em `127.0.0.1:4018`
- alias oficial do modelo: `hermes-code`

## PC2

- workstation de operacao e cockpit
- AI Cockpit em `127.0.0.1:4140`
- usa tunel para consumir LiteLLM do PC1
- OpenCode Desktop deve usar `litellm-local` e `hermes-code`

## Homelab Context

- fonte canonica do plano MCP/Aider-like
- define contexto Fase 1 e Fase 2 para projetos
- concentra futuro MCP read-only, harness, repo-map, skills e hooks

## Hermes Brain

- nao e runtime
- nao e backup
- nao substitui `homelab-context`
- agrega decisoes, registries e runbooks globais

## Proibido

- acessar secrets
- tocar producao sem gate humano
- inventar nova fonte canonica paralela
- tratar snapshot como backup
- implementar MCP write ou shell agora

## Escalada

- Fase 1 e obrigatoria
- Fase 2 so com justificativa
- P0 sempre exige gate humano

## Leia depois

1. `mural/PHASE1-MINIMAL-CONTEXT.md`
2. `mural/CANONICAL-SOURCES.md`
3. `mural/NEXT-ACTIONS.md`
4. `sources/homelab-context.md`
5. `mural/PHASE2-DEEP-CONTEXT.md` somente se precisar
