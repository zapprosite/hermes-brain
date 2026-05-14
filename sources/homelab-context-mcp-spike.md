# Homelab Context MCP Spike

- path: `/srv/apps/homelab-context/mcp`
- repo: `zapprosite/homelab-context`
- audit: `/srv/ops/audits/homelab-context-mcp-spike-20260514-200336.md`
- status: `versioned_dry_run_spike`
- nao e production MCP
- sem HTTP
- sem gateway
- SDK MCP: not installed / not active

## Resources dry-run

- `hermes://phase1`
- `hermes://canonical-sources`
- `homelab://context/security`

## Prompts dry-run

- `start-task`
- `request-phase2`

## Validation

- tests: `unittest OK`
- smoke:
  - `--list OK`
  - `--resource hermes://phase1 OK`
- next step: `Python SDK vs FastMCP spike`

## Safety

- tools reais perigosas: nenhuma
- sem conteudo sensivel
- forbidden:
  - shell
  - write_file
  - git_write
  - restart_service
  - terraform_apply
  - cloudflare_tunnel
  - read_secret
  - read_env
  - HTTP
  - gateway
