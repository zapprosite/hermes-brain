# MCP Sandbox And Allowlist Policy

## Regras basicas

- todos externos comecam denied
- `stdio` local preferred
- container sandbox before broad tools
- no host `/srv` mount unless read-only and allowlisted
- no `master.env`
- no `secret-quarantine`
- no old SSD
- per-tool risk label
- per-tool budget/timeout
- logs required

## Regras adicionais

- HTTP somente depois, e apenas em `127.0.0.1`
- sem shell
- sem write
- sem git push
- sem restart
- sem Terraform
- sem Cloudflare

## Gate de promocao

- smoke read-only aprovado
- structured errors verificados
- trace e audit ativos
- owner definido
- allowlist documentada
