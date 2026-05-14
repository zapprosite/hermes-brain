# Docker Compose Env Pattern

## Padrao `env_file`

```yaml
services:
  app:
    env_file:
      - .env
```

## Padrao `environment`

```yaml
services:
  app:
    environment:
      - DATABASE_URL=${DATABASE_URL}
      - API_KEY=${API_KEY}
```

## Regra

- `.env` real nunca vai para Git
- `.env.example` pode existir com placeholders
- em Dokploy, variaveis da UI precisam ser referenciadas ou carregadas via `env_file`
