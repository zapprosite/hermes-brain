# Escalation Rules

- Fase 1 e obrigatoria
- Fase 2 so com justificativa
- P0 exige gate humano
- P1 exige plano e rollback
- P2 pode executar com audit
- P3 e docs ou read-only

## Exemplos

- restart de servico critico = P0
- alterar `/srv/infra/env/master.env` = P0
- editar `README.md` = P3
- criar app local novo = P2 ou P1 conforme escopo
- MCP com write ou shell = P0 e proibido agora
