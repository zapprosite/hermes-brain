# Tunnel Terraform Backup

- inventariar Terraform e tunnel sem expor tokens
- separar configs sanitizadas de credenciais reais
- tratar como sensiveis: `cloudflared` credentials json, `cert.pem`, `tfstate`, `tfvars`, API tokens e tunnel secrets
- Git recebe apenas docs sanitizados
- backup real deve ser criptografado
- `terraform apply` e P0
- Cloudflare Tunnel publico exige policy explicita
- tunnel credentials nunca entram no Git
