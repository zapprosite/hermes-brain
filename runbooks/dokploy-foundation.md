# Dokploy Foundation

- Dokploy sera o deploy panel oficial futuro
- nao instalar agora
- antes dele: vault, tunnel backup, policy de exposicao e snapshot/backup
- Dokploy deve iniciar em modo localhost ou LAN controlada, sem tunel publico
- apps devem usar `env_file` ou `environment` explicito
- nao depender da UI para injetar env automaticamente
- para volumes com backup e restore, preferir Docker named volumes
- bind mounts so para configs simples e conscientes
- secrets reais nao entram no Git nem em templates
- primeiro app teste deve ser dummy e local, nao Hermes Agent
