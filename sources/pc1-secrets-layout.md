# PC1 Secrets Layout

## Paths esperados

- `/srv/infra/env/master.env`
- `/srv/infra/env/master.env.example`
- `/srv/infra/env/master.env.schema.md`
- `/srv/infra/env/apps/`
- `/srv/infra/env/encrypted/`

## Paths proibidos

- `/srv/imports/old-hd/secret-quarantine`
- `/mnt/old-hd-wilprodutor/srv/secrets-config-2026-05-10`
- `/mnt/old-hd-wilprodutor/.env.md`

## O que agentes podem ler

- `master.env.example`
- `master.env.schema.md`
- docs sanitizados e inventarios

## O que so humano ou root pode ler

- `master.env`
- credentials reais de tunnel
- `tfstate`, `tfvars`, `pem`, `json` sensiveis
