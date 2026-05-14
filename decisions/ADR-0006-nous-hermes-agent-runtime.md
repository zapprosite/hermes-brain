# ADR-0006 Nous Hermes Agent Runtime

- decisao: usar Nous Hermes Agent como runtime consumidor
- motivo: ja tem CLI, gateway, skills, memory, MCP e providers
- alternativa rejeitada: criar app proprio agora
- restricoes: sem YOLO, sem gateway publico, sem MCP write e sem shell
- modelo local: `hermes-code` via LiteLLM
- fonte canonica de MCP e contexto: `homelab-context`
