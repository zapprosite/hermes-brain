# Master Env Schema Template

| variable | purpose | owner app | required | secret level | source | rotation note | may agents read? |
| --- | --- | --- | --- | --- | --- | --- | --- |
| LITELLM_MASTER_KEY | autenticar gateway LiteLLM local | litellm-local | yes | high | local manual | rotacionar quando exposto | no/example-only |
| OPENROUTER_API_KEY | acesso a provider externo quando permitido | provider-router | no | high | local manual | rotacionar ao trocar provider | no/example-only |
| CLOUDFLARE_API_TOKEN | operacoes de DNS e tunnel | cloudflare | no | critical | local manual | rotacao curta | no/example-only |
| CLOUDFLARE_ACCOUNT_ID | identificar conta Cloudflare | cloudflare | no | medium | local manual | revisar quando trocar conta | no/example-only |
| HERMES_LITELLM_API_KEY | acesso do Hermes Agent ao LiteLLM | hermes-agent | no | high | local manual | rotacionar ao recriar perfil | no/example-only |
