# Security

- proibido colocar secrets neste repo
- proibido versionar `master.env`, `auth.json`, `credentials.json`, `.credentials.json`, `.env`, `*.env`, tokens e private keys
- proibido versionar dumps brutos, logs grandes, bancos, caches e modelos
- repo pode ser publico provisoriamente ou privado; mesmo privado nao recebe segredo
- sem GitHub runner local
- sem GitHub Actions que fazem SSH
- sem deploy automatico
- MCP v1 deve ser read-only
