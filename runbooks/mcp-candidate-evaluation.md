# MCP Candidate Evaluation

Use esta matriz antes de escolher framework, proxy ou gateway para o MCP canonico.

## Criterios

| Criterio | Pergunta | Peso sugerido |
| --- | --- | --- |
| seguranca | o candidato facilita deny-by-default, allowlist e gate humano? | 5 |
| read-only facil | e simples bloquear escrita e shell em v1? | 5 |
| resources/prompts | suporta bem `resources` e `prompts` sem gambiarras? | 5 |
| stdio | suporta `stdio` de forma simples e estavel? | 5 |
| Streamable HTTP local | suporta HTTP local apenas em `127.0.0.1` sem inflar risco? | 4 |
| integracao Hermes Agent | encaixa no runtime consumidor futuro? | 3 |
| integracao Codex/OpenCode | funciona bem com clientes e harnesses esperados? | 3 |
| Python stack | combina com Python, FastAPI, Qdrant e Postgres? | 5 |
| observabilidade | oferece logs, tracing ou ganchos claros de audit? | 4 |
| isolamento | reduz risco de acesso amplo a disco, rede e comandos? | 5 |
| maturidade | documentacao, comunidade e estabilidade sao suficientes? | 4 |
| risco operacional | quanto adiciona de complexidade para operar no PC1? | 5 |

## Escala

- 1 = ruim ou ausente
- 2 = fraco
- 3 = aceitavel
- 4 = bom
- 5 = muito bom

## Gatilhos de eliminacao

- exige write para entregar valor minimo
- pressupoe exposicao de rede antes do contrato local
- depende de secrets ou credenciais fora do fluxo seguro
- amplia filesystem sem allowlist
- introduz gateway antes de audit e smoke locais

## Candidatos iniciais para preencher

| Candidato | Seguranca | Read-only | Resources/Prompts | Stdio | HTTP local | Python stack | Observabilidade | Isolamento | Maturidade | Risco operacional | Nota |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| MCP Python SDK oficial | | | | | | | | | | | |
| MCP TypeScript SDK oficial | | | | | | | | | | | |
| FastMCP standalone | | | | | | | | | | | |
| Reference servers oficiais | | | | | | | | | | | |
| ToolHive | | | | | | | | | | | |
| MXCP | | | | | | | | | | | |
| MCP Plexus | | | | | | | | | | | |
| MCPProxy | | | | | | | | | | | |
| mcp-guardian | | | | | | | | | | | |
| universal-mcp | | | | | | | | | | | |

## Resultado esperado

- selecionar base inicial
- registrar descartes temporarios
- separar o que e framework de servidor do que e gateway/runtime
- impedir implementacao precoce de componentes de alto risco
