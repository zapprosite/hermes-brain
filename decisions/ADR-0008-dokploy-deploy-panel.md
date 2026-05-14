# ADR-0008 Dokploy Deploy Panel

- decisao: usar Dokploy como deploy panel futuro oficial
- Coolify fora do plano
- instalar so apos secrets vault, tunnel backup e policy
- primeiro modo: controlado, sem exposicao publica
- usar Docker Compose com env explicito
- usar named volumes para dados que precisam de backup
