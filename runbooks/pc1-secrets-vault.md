# PC1 Secrets Vault

## Arquitetura recomendada

```text
/srv/infra/env/
  master.env                  # real, 0600, nunca em Git
  master.env.example          # placeholders
  master.env.schema.md        # sem valores
  README.md                   # regras
  apps/
    dokploy.env
    hermes-agent.env
  encrypted/
    master.env.sops.yaml      # fase futura com SOPS + age
```

## Regras

- `master.env` e a fonte sensivel canonica local
- `master.env.example` espelha chaves, nunca valores
- `master.env.schema.md` documenta proposito, owner, app, risco e obrigatoriedade
- agentes podem ler example e schema, nunca `master.env`
- SOPS + age sera usado para backup criptografado e versionavel
- HashiCorp Vault server fica para fase futura se necessario
- servicos cloud de secrets nao sao o padrao local-first
