# ADR-0011 External MCP Adoption Strategy

## Status

Accepted

## Decisao

- nao reinventar tudo
- adotar externos indispensaveis com curadoria
- ToolHive e futuro provavel para gateway/runtime
- MCP Python SDK e FastMCP sao candidatos para nosso MCP canonico
- reference servers sao estudo/sandbox, nao producao direta
- Postgres, Qdrant, Git e Filesystem so com allowlist, read-only e RLS quando aplicavel
- seguranca e trace audit vem antes de promocao

## Racional

- o ecossistema MCP ja tem componentes uteis demais para ignorar
- a adocao precisa ser seletiva para nao importar risco junto com conveniencia
- nosso core continua pequeno e auditavel se a politica de sandbox vier antes da integracao

## Consequencias

- shortlist externa vira input para spikes futuros, nao permissao de instalacao
- `homelab-context-mcp` segue como primeiro MCP real interno
- gateways e registries externos continuam auxiliares, nao fonte canonica
