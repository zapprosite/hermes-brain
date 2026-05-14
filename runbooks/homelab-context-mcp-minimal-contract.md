# Homelab Context MCP Minimal Contract

Contrato v1 do primeiro MCP canonico. Documentacao apenas.

## Objetivo

Entregar um `homelab-context-mcp` read-only, orientado a contexto e seguro para agentes.

## Transport

- v1: `stdio`
- fase posterior: HTTP local apenas em `127.0.0.1`

## Resources

- `hermes://phase1`
- `hermes://phase2/index`
- `hermes://canonical-sources`
- `hermes://registries/apps`
- `hermes://registries/services`
- `hermes://registries/cores`
- `homelab://context/architecture`
- `homelab://context/security`
- `homelab://context/prd-v2`

## Prompts

- `start-task`
- `request-phase2`
- `pre-change-check`
- `write-audit`
- `generate-pipeline-json`
- `explain-risk`

## Tools permitidas

- `list_resources`
- `read_resource`
- `list_prompts`
- `get_prompt`

## Tools proibidas

- `shell`
- `write_file`
- `git_write`
- `restart_service`
- `terraform_apply`
- `cloudflare_tunnel`
- `read_secret`
- `read_env`
- `docker_run`
- `dokploy_deploy`

## Regras operacionais

- deny-by-default
- allowlist explicita
- sem acesso a secrets
- sem broad filesystem
- P0 exige gate humano
- audit obrigatorio antes de gateway

## Fora de escopo v1

- escrita de arquivos
- execucao de comandos
- restart de servicos
- deploy
- Terraform
- Cloudflare
