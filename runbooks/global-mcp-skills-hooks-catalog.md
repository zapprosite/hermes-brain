# Global MCP Skills Hooks Catalog

Este catalogo global define um unico core compartilhado por todos os consumidores.

## Principio

- existe um catalogo global
- existem varias ferramentas consumidoras
- nao duplicamos catalogo por IDE, CLI ou app
- instancias herdam o core por versao

## Papel de cada camada

- MCP serve contexto e ferramentas
- skills ensinam procedimento e fluxo operacional
- hooks fazem enforcement, gates e auditoria

## Consumo

- Codex, OpenCode, Hermes Agent, Claude Code e GPT Web leem os mesmos contratos
- consumidores podem renderizar isso de formas diferentes
- o contrato central permanece unico

## Regras

- nenhum consumidor cria um MCP proprio como fonte paralela
- `homelab-context` continua canonico para o context engine
- o primeiro MCP real e spike continua sendo `homelab-context-mcp` read-only
- a external MCP shortlist e complementar, nao conflitante

## Versionamento

- `hermes-brain` publica contratos e catalogos
- `/srv/core` implementa o core real em fase posterior
- instancias e apps consomem por versao aprovada, nao por copia informal
