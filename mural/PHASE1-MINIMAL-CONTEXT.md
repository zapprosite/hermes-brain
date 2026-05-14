# Phase 1 Minimal Context

- PC1 e servidor com runtime real em `/srv`
- Qwen local responde via `llama-qwen36.service` em `127.0.0.1:8001`
- LiteLLM local responde via `litellm-local.service` em `127.0.0.1:4018`
- PC2 e workstation com AI Cockpit, OpenCode e tunel para PC1
- `homelab-context` e a fonte canonica do MCP/Aider-like
- state repos sao inventarios sanitizados
- snapshot nao e backup
- P0 exige gate humano
- secrets sao proibidos
- usar `hermes-code` como modelo local padrao
