# External MCP Adoption Policy

## Fases

1. discover
2. document
3. classify risk
4. local sandbox
5. read-only smoke
6. security scan
7. trace audit
8. allowlist
9. promote to core registry
10. version lock
11. instance adoption

## Proibido

- instalar direto em producao
- broad filesystem
- write tools
- credentials in env visible to tools
- HTTP public
- gateway public
- no logs

## Regras

- discovery nao implica aprovacao
- promotion exige risco classificado e owner claro
- sandbox vem antes de qualquer tentativa de consumo real
- write e mutacao ficam fora desta politica inicial
