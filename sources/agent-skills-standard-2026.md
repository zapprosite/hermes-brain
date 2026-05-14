# Agent Skills Standard 2026

Atualizado em 2026-05-14.

## Resumo

- Agent Skills sao bundles reutilizaveis de instrucoes, scripts e recursos
- o mesmo conceito serve como base para `skills-core`
- o catalogo local nao deve depender de um vendor unico
- skills devem ser legiveis por Codex, Hermes Agent, OpenCode e GPT Web
- cada skill precisa ter contrato, risco e smoke

## Direcao para o homelab

- usar `SKILL.md` como contrato humano-legivel
- manter recursos auxiliares desacoplados quando necessario
- separar instrucoes, recursos e scripts por risco
- preferir skills auditaveis, versionadas e com acoplamento baixo a runtime

## Regras locais

- skill nao substitui MCP
- skill nao substitui hook
- skill nao autoriza secrets, shell ou write por si so
- skill precisa declarar entradas permitidas e acoes proibidas

## Fontes

- OpenAI Academy Skills: https://openai.com/academy/skills/
- OpenAI on reusable skill bundles: https://openai.com/index/equip-responses-api-computer-environment/
- Claude Code skills docs: https://code.claude.com/docs/en/skills
