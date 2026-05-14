# MCP Production Security 2026

Atualizado em 2026-05-14.

## Riscos principais

- tool poisoning
- puppet servers
- prompt injection em tool metadata
- cross-tool credential propagation
- overprivileged tools
- filesystem broad access
- git write
- browser/fetch remote injection
- missing identity propagation
- missing tool budgets
- missing structured errors
- weak observability

## Politicas obrigatorias

- deny by default
- allowlist
- read-only first
- stdio/local first
- `127.0.0.1` only for HTTP
- no secrets
- no write tools
- tool budget
- timeout
- structured errors
- trace/audit logs
- smoke tests
- sandbox/container before external MCP

## Interpretacao local

- nenhum MCP externo entra direto em producao
- metadata de registry ou README nunca basta para confianca
- proxies e gateways so entram depois de audit local
- toda promocao precisa de trilha de risco, smoke e allowlist
- qualquer write capability exige gate humano e design separado

## Controles minimos

- identidade clara entre cliente, proxy e servidor
- timeouts curtos e budgets por ferramenta
- erros estruturados para observabilidade e bloqueio automatizado
- logs e traces por request
- bloqueio de segredos em contexto, env e outputs

## Fontes de referencia

- MCP security considerations e docs: https://modelcontextprotocol.io/
- MCP reference servers warning: https://github.com/modelcontextprotocol/servers
- GitHub MCP overview and push protection note: https://docs.github.com/en/copilot/concepts/context/mcp
- ToolHive platform overview: https://github.com/stacklok/toolhive
