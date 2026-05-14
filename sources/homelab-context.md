# Homelab Context

- repo: `zapprosite/homelab-context`
- visibility: `private`
- local_path: `/srv/apps/homelab-context`
- branch: `main`
- current_main_commit: `6fb20c7`
- status: `reconciled_published`
- role: `canonical_context_engine`

## Contains

- context engine docs
- `AGENTS.md`
- `SECURITY.md`
- `STATUS.md`
- `ROADMAP.md`
- `mcp/` dry-run spike
- legacy remote snapshot

## Legacy

- remote old docs preserved under `legacy/remote-main-20260514`
- legacy docs are not source of truth

## Audit

- `/srv/ops/audits/homelab-context-git-bootstrap-20260514-203756.md`
- `/srv/ops/audits/homelab-context-reconcile-20260514-204835.md`
- `/srv/ops/audits/homelab-context-pr1-merge-20260514-205849.md`

## Boundaries

- no secrets
- no `master.env`
- no `secret-quarantine`
- no SDK MCP real yet
- no HTTP/gateway
- no ToolHive yet

## Rules

- `hermes-brain` nao duplica os PRDs nem a arquitetura do context engine
- mudancas de arquitetura do context engine devem ocorrer em `homelab-context`
- `hermes-brain` segue como indice, mural e ledger global
- state repos continuam como inventario sanitizado, nao fonte canonica
