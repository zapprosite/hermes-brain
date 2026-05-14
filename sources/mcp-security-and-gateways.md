# MCP Security And Gateways

Atualizado em 2026-05-14.

## Regras canonicamente seguras para v1

- MCP v1 sera read-only
- `stdio` vem primeiro
- HTTP vem depois e apenas em `127.0.0.1`
- sem `shell`
- sem `write`
- sem `git_write`
- sem `restart_service`
- sem `terraform`
- sem `cloudflare`
- allowlist explicita de `resources`, `prompts` e `tools`
- sem secrets
- sem filesystem amplo
- P0 exige gate humano
- `logs` e `audit` sao obrigatorios antes de qualquer gateway
- ToolHive ou outro gateway so entram depois do MCP minimo validado

## Riscos principais

- ampliar superficie cedo demais com transport remoto
- expor shell ou escrita antes de politica de auditoria madura
- copiar o comportamento de reference servers sem restricao local
- transformar gateway em atalho de producao antes do contrato minimo estar estavel

## Fases recomendadas

1. Contrato minimo read-only em `stdio`
2. Recursos e prompts canonicos com allowlist
3. Auditoria, smoke e observabilidade local
4. `Streamable HTTP` ou `SSE` local somente em `127.0.0.1`
5. Gateway/runtime apenas quando o MCP minimo estiver validado

## Nao objetivos desta fase

- expor porta publica
- gateway compartilhado
- execucao shell
- escrita em repo
- deploy via Dokploy
- operacao automatica de Terraform, tunel ou servicos

## Fontes primarias

- MCP Python SDK docs: https://py.sdk.modelcontextprotocol.io/
- MCP reference servers: https://github.com/modelcontextprotocol/servers
- ToolHive: https://github.com/stacklok/toolhive
