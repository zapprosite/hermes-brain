# Homelab Context MCP Spike Status

O spike existe no filesystem em `/srv/apps/homelab-context/mcp`, mas ainda precisa de decisao de versionamento antes de qualquer ampliacao.

## Opcoes

1. transformar `/srv/apps/homelab-context` em repo Git se ainda nao for
2. mover ou canonizar para repo existente
3. criar repo proprio `homelab-context` se necessario

## Antes de instalar SDK

- decidir versionamento
- revisar codigo
- criar smoke real `stdio`
- manter sem HTTP
- manter read-only
