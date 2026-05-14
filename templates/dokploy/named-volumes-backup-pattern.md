# Named Volumes Backup Pattern

- usar Docker named volumes para dados importantes quando quiser backup via Dokploy
- bind mounts sao uteis para config, mas nao entram no volume backup
- bancos e Qdrant devem preferir named volumes se forem gerenciados pelo Dokploy
