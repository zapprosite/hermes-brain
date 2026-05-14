# SOPS Age Policy

- instalar `age` e `sops` apenas depois
- gerar age key fora do Git
- guardar key com permissao `0600`
- criptografar secrets para `master.env.sops.yaml`
- versionar apenas arquivo criptografado se a policy permitir
- nunca versionar cleartext
- manter backup externo criptografado
