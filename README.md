# Hermes Brain

Hermes Brain e a memoria global e mural de contexto do homelab/IA.

## O que e

- indice de fontes canonicas
- decisoes cross-PC
- mural Fase 1 e Fase 2
- registries globais
- runbooks globais
- memoria GPT Web para agentes e conectores

## O que nao e

- runtime
- backup
- substituto de `PC1-AI-VISION`
- substituto de `PC2-AI-VISION`
- substituto de `/srv/apps/homelab-context`

## Fontes relacionadas

- `PC1-AI-VISION` = state repo sanitizado do PC1
- `PC2-AI-VISION` = state repo sanitizado do PC2
- `/srv/apps/homelab-context` = fonte canonica do MCP/Aider-like e context engine
- `zapprosite/homelab-context` = repo proprio privado, reconciliado e publicado

## Papel do Hermes Brain

- consolidar contexto global sem copiar tudo
- apontar para fontes canonicas
- registrar decisoes e riscos cross-PC
- servir como ponto inicial de leitura para GPT Web e agentes

## Limites

- Qdrant e Mem0 entram depois como recall semantico, nunca como fonte primaria
- MCP real entra depois via `homelab-context` read-only
- este repo nao deve reescrever PRD nem arquitetura do `homelab-context`
- antes de `mcp-core`, este repo pesquisa candidatos, registra ADR e define contrato minimo
- `homelab-context-mcp` v1 sera read-only
- gateway/runtime MCP entram apenas depois da validacao do MCP minimo
- shortlist externa MCP 2026 entra como curadoria, nunca como permissao de instalar direto
- PR #8 foi fechado por estar stale e regressivo
- o catalogo global sera recriado em branch v2 sobre `main`
- o spike local `homelab-context-mcp` existe em dry-run
- o spike `homelab-context-mcp` agora esta versionado no repo canonico

## Secrets Vault And Dokploy

- secrets vault e o proximo bloco antes da instalacao do Hermes Agent
- `master.env` local permanece fonte sensivel canonica, fora do Git
- `master.env.example` e `master.env.schema.md` podem existir apenas de forma sanitizada
- Dokploy sera o deploy panel oficial futuro
- Dokploy nao sera instalado agora
- Dokploy vem depois de vault, tunnel backup, policy de exposicao e snapshot/backup
- Dokploy sera tratado como experimento isolado e controlado nas fases iniciais

## Nous Hermes Agent

- Nous Hermes Agent sera o runtime consumidor futuro
- `hermes-brain` nao implementa agente
- `homelab-context` continua canonico
- Hermes Agent usara LiteLLM com `hermes-code`
- a adaptacao sera por `SOUL.md`, `AGENTS.md`, `MEMORY.md`, config e MCP read-only, nao por fork ou hack do harness inicialmente

## MCP Strategy

- `hermes-brain` documenta candidatos e estrategia, mas nao implementa `mcp-core`
- nenhuma implementacao de `mcp-core` deve ocorrer sem ADR aprovada
- a base inicial provavel e o MCP Python SDK oficial
- o local canonico previsto para implementacao futura continua sendo `/srv/apps/homelab-context/mcp`
- nao somos conservadores por principio: adotaremos externos bons, mas com sandbox e allowlist
- proxima fase: spike MCP `stdio` real controlado via Python SDK vs FastMCP, tracked na issue `#2` de `zapprosite/homelab-context`
- PR futuro: ToolHive evaluation
- `homelab-context` ja esta versionado e reconciliado; o proximo passo e o spike real controlado
