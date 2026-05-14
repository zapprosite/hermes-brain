# ADR-0010 Global MCP Skills Hooks Catalog

## Status

Accepted

## Decisao

- criar catalogo global unico de MCP servers, skills e hooks
- todos os agentes consomem os mesmos contratos
- nao criar um MCP por CLI ou IDE
- Codex, OpenCode, Hermes Agent, Claude Code e GPT Web usam contratos comuns
- implementacao real fica para fase posterior em `/srv/core`
- `homelab-context` continua fonte canonica do context engine
- o primeiro MCP real e spike sera `homelab-context-mcp` read-only
- a external MCP adoption policy de `ADR-0011` continua valida e complementar

## Racional

- o problema principal e governanca e consistencia, nao multiplicacao de runtimes
- catalogos globais evitam forks comportamentais por consumidor
- skills e hooks precisam ser compartilhados para enforcement uniforme
- implementacao fica fora deste repo para manter `hermes-brain` apenas como memoria e contrato

## Consequencias

- novos consumidores devem aderir ao core global
- `/srv/core` vira destino de implementacao futura, nao este repo
- gateways e runtimes adicionais continuam posteriores ao MCP minimo
