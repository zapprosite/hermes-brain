# ADR-0009 Canonical MCP Strategy

## Status

Accepted

## Contexto

- `homelab-context` continua como fonte canonica do context engine e do futuro MCP/Aider-like
- `hermes-brain` serve para registrar decisoes, riscos, contratos e referencias globais
- ja existe decisao de MCP read-only first em `ADR-0003`
- ainda nao existe decisao fechando base de SDK, faseamento de gateway e contrato minimo de `homelab-context-mcp`

## Decisao

- estudar candidatos antes de criar qualquer `mcp-core`
- manter como base inicial mais provavel o MCP Python SDK oficial
- registrar o local canonico previsto do MCP em `/srv/apps/homelab-context/mcp`
- `hermes-brain` documenta e orienta, mas nao implementa
- `homelab-context` continua fonte canonica do context engine
- o primeiro MCP sera `homelab-context-mcp` em modo read-only
- ToolHive, Dokploy e gateways ficam para fases posteriores

## Racional

- a stack atual do homelab e majoritariamente Python
- o primeiro problema e contexto controlado, nao orquestracao multi-tenant
- `stdio` e read-only reduzem risco operacional e superficie de ataque
- gateways e runtimes adicionam complexidade antes de existir contrato minimo estabilizado

## Consequencias

- nenhum `mcp-core` deve ser implementado sem ADR aprovada
- o primeiro artefato de implementacao futura precisa nascer em `homelab-context`, nao em `hermes-brain`
- reference servers permanecem referencia de estudo, nao base direta de producao
- FastMCP standalone pode ser avaliado em spike, mas nao esta escolhido como base canonica

## Faseamento

1. pesquisar candidatos e registrar evidencias
2. definir contrato minimo de resources e prompts
3. construir `homelab-context-mcp` read-only em `stdio`
4. adicionar observabilidade, audit e smoke locais
5. considerar transporte HTTP local em `127.0.0.1`
6. so depois estudar gateway/runtime como ToolHive

## Nao objetivos

- implementar MCP write
- expor rede publica
- instalar ToolHive
- configurar Dokploy
- alterar `/srv/apps/homelab-context` nesta rodada
