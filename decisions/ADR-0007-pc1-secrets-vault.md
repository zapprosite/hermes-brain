# ADR-0007 PC1 Secrets Vault

- decisao: usar `master.env` local como fonte sensivel canonica no curto prazo
- usar `master.env.example` e schema como espelho legivel por agentes
- evoluir para SOPS + age
- nao usar HashiCorp Vault server agora
- nao permitir agentes lerem cleartext
