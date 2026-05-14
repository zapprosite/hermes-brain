# MCP Server Candidates 2026

Atualizado em 2026-05-14.

Escopo: registrar candidatos de framework, reference server e gateway para o futuro MCP canonico, sem implementar nada neste repo.

## Premissas

- `hermes-brain` documenta e aponta
- `/srv/apps/homelab-context` continua fonte canonica do context engine
- v1 precisa ser read-only, auditavel e sem exposicao de rede publica
- o primeiro alvo e `homelab-context-mcp`, nao um gateway multi-tenant

## Candidatos principais

### MCP Python SDK oficial

- base provavel para `homelab-context-mcp`
- SDK oficial Tier 1 para server e client
- cobre `resources`, `prompts`, `tools`, `stdio`, `SSE` e `Streamable HTTP`
- encaixa bem com stack Python, FastAPI/ASGI, Qdrant e Postgres
- combinacao mais conservadora para um MCP local e auditavel no PC1
- recomendacao atual: manter como base inicial mais provavel

Observacao: a linha estavel atual e `v1.x`; o branch `main` do repo upstream contem trabalho de `v2` em desenvolvimento.

### MCP TypeScript SDK oficial

- bom encaixe para apps Node/Web e clientes web
- SDK oficial Tier 1
- a documentacao atual do branch `main` indica `v2` em desenvolvimento e pre-alpha
- a propria documentacao upstream recomenda `v1.x` para producao ate o `v2` estabilizar
- nao sera a base inicial do `homelab-context-mcp`

Uso previsto: integracoes futuras de UI, apps Node e edge tools, nao o servidor canonico inicial do PC1.

### FastMCP standalone

- excelente DX para Python
- evoluiu para um framework standalone alem do FastMCP embutido no SDK Python v1
- oferece composicao, proxying e geracao a partir de FastAPI/OpenAPI
- e um bom candidato como camada de produtividade
- nao deve ser decidido como base canonica antes de um spike controlado

Leitura atual: pode acelerar desenvolvimento, mas adiciona decisao extra de framework; por isso fica como opcao de produtividade a validar, nao como base decidida agora.

### Model Context Protocol reference servers

- uteis para estudar padroes de `resources`, `prompts`, `tools`, transports e anotacoes de seguranca
- o repositorio upstream deixa claro que sao exemplos de referencia e nao solucao pronta de producao
- servidores como `filesystem`, `git` e `memory` sao especialmente arriscados sem sandbox e allowlist estrita
- nao devem ser usados como base de producao direta no homelab

Uso previsto: referencia de padrao e smoke de contrato, nunca promocao direta para producao.

### ToolHive

- candidato futuro para runtime, gateway, registry e operacao multi-servidor
- valor principal: isolamento em container, policy, auditoria e observabilidade
- faz mais sentido depois de existir um MCP minimo validado
- nao instalar agora

Leitura atual: promissor para fase posterior de governanca, mas excessivo para o primeiro MCP read-only local.

## Pesquisar depois

- `mxcp`
- `MCP Plexus`
- `MCPProxy`
- `mcp-guardian`
- `universal-mcp`

Estado desses itens nesta rodada: backlog de pesquisa, sem selecao canonica.

## Direcao atual

- estudar candidatos antes de criar qualquer `mcp-core`
- manter o MCP Python SDK oficial como base inicial mais provavel
- usar FastMCP standalone apenas se um spike mostrar ganho real sem aumentar risco operacional
- tratar gateways e runtimes multi-tenant como fase posterior

## Fontes primarias

- MCP SDK index: https://modelcontextprotocol.io/docs/sdk
- Python SDK oficial: https://github.com/modelcontextprotocol/python-sdk
- Python SDK docs: https://py.sdk.modelcontextprotocol.io/
- TypeScript SDK docs: https://ts.sdk.modelcontextprotocol.io/
- TypeScript SDK v2 docs: https://ts.sdk.modelcontextprotocol.io/v2/
- Reference servers oficiais: https://github.com/modelcontextprotocol/servers
- FastMCP: https://github.com/jlowin/fastmcp
- FastMCP docs: https://gofastmcp.com/
- ToolHive: https://github.com/stacklok/toolhive
