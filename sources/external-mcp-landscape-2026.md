# External MCP Landscape 2026

Atualizado em 2026-05-14.

Escopo: shortlist curada de MCPs externos, gateways, reference servers, data servers e ferramentas de seguranca que valem estudo, sandbox ou rejeicao temporaria. Documentacao apenas.

## Premissas

- `homelab-context` continua fonte canonica do context engine
- o primeiro MCP real interno continua sendo `homelab-context-mcp` read-only
- nao vamos reinventar tudo; vamos adotar externos bons com curadoria
- `install_now` permanece `false` para todos os itens desta rodada

## SDKs

### MCP Python SDK oficial

- purpose: base para construir servidores e clientes MCP em Python
- why useful: Tier 1 oficial, bom encaixe com stack Python, `stdio` e `Streamable HTTP`
- risk: baixo para desenvolvimento, medio se usado sem policy de seguranca
- adoption_status: canonical_candidate
- install_now: false
- required_sandbox: n/a para estudo; qualquer runtime futuro segue allowlist local
- owner_core: homelab-context

### MCP TypeScript SDK oficial

- purpose: construir servidores e clientes MCP em TypeScript/Node
- why useful: forte para apps web, IDE plugins e clientes remotos
- risk: medio por deslocar a stack inicial para Node e por superficie HTTP remota
- adoption_status: useful_not_initial_base
- install_now: false
- required_sandbox: n/a para estudo; runtime futuro local ou containerizado
- owner_core: future_web_or_node_consumers

### FastMCP standalone

- purpose: framework de produtividade para criar MCPs em Python com melhor DX
- why useful: acelera prototipacao, integra com FastAPI/OpenAPI e reduz boilerplate
- risk: medio por adicionar camada extra alem do SDK oficial
- adoption_status: spike_candidate
- install_now: false
- required_sandbox: n/a para estudo; spike em repo separado/controlado
- owner_core: homelab-context

## Gateways, runtimes e registries

### ToolHive

- purpose: gateway/runtime/registry para operar MCPs com isolamento, policy e observabilidade
- why useful: containers isolados, policy por request, logs e trilha para Kubernetes
- risk: medio_alto se introduzido antes do MCP minimo validado
- adoption_status: future_probable_gateway
- install_now: false
- required_sandbox: container runtime isolado e policy local
- owner_core: future_srv_core

### MCP registries/directories

- purpose: discovery de servidores publicados e seus metadados
- why useful: acelera pesquisa, comparacao e curadoria
- risk: medio por metadata nao equivaler a confianca operacional
- adoption_status: discovery_only
- install_now: false
- required_sandbox: nenhum para leitura; jamais promover por descoberta apenas
- owner_core: hermes-brain

### mcp-guardian

- purpose: camada de proxy/controle para MCPs com foco em seguranca
- why useful: reforca mediacao e controle de acesso entre cliente e servidores
- risk: medio_alto ate auditoria propria
- adoption_status: research_needed
- install_now: false
- required_sandbox: local isolated proxy path
- owner_core: future_srv_core

### mcp-proxy

- purpose: bridge/proxy entre transports e agregacao de servidores
- why useful: pode unificar `stdio`, SSE e `Streamable HTTP`
- risk: medio_alto por ampliar superficie e mascarar identidade/origem
- adoption_status: research_needed
- install_now: false
- required_sandbox: isolated local proxy only
- owner_core: future_srv_core

### MXCP

- purpose: framework enterprise para MCP com policy, tipos, audit e governanca
- why useful: forte para ambientes de dados e operacao controlada
- risk: medio por complexidade, licenciamento e sobreposicao com core proprio
- adoption_status: research_needed
- install_now: false
- required_sandbox: isolated evaluation env
- owner_core: future_srv_core

### MCP Plexus

- purpose: framework multi-tenant para composicao e operacao de MCPs
- why useful: promissor para cenarios multi-servidor e multi-consumidor
- risk: medio_alto por complexidade e maturidade ainda incerta
- adoption_status: research_needed
- install_now: false
- required_sandbox: isolated evaluation env
- owner_core: future_srv_core

## Reference and data servers

### filesystem

- purpose: acesso a arquivos e diretorios
- why useful: leitura localizada de docs, codigo e artefatos
- risk: alto por broad filesystem access
- adoption_status: rejected_now
- install_now: false
- required_sandbox: read-only, path allowlist, container sandbox
- owner_core: external_reference

### git

- purpose: status, log, diff e leitura de repos
- why useful: util para contexto tecnico e revisao
- risk: alto se write for habilitado
- adoption_status: future_readonly
- install_now: false
- required_sandbox: read-only, no commit/push, repo allowlist
- owner_core: external_reference

### memory

- purpose: memoria semantica ou armazenamento leve de contexto
- why useful: recall complementar
- risk: medio por tendencia a virar fonte paralela de verdade
- adoption_status: study_only
- install_now: false
- required_sandbox: isolated data scope and audit
- owner_core: external_reference

### fetch

- purpose: recuperar conteudo web e docs remotos
- why useful: util para documentacao e pesquisa controlada
- risk: alto por remote injection e data poisoning
- adoption_status: future_sandbox
- install_now: false
- required_sandbox: outbound allowlist, timeout, content filters
- owner_core: external_reference

### postgres

- purpose: consultas SQL e inspecao de schema
- why useful: forte candidato para catalogo RAG, schemas e visoes operacionais
- risk: medio_alto se sem role read-only, budgets e RLS
- adoption_status: future_readonly_views
- install_now: false
- required_sandbox: readonly role, views, RLS, timeout, query budget
- owner_core: future_srv_core

### redis

- purpose: estado de cache, filas e metadados temporarios
- why useful: observabilidade de cache/queue
- risk: medio_alto por mutacao facil e baixo atrito para dano operacional
- adoption_status: future_observability_only
- install_now: false
- required_sandbox: read-only, command allowlist, timeout
- owner_core: future_srv_core

### sqlite

- purpose: consultas em bases locais pequenas
- why useful: bom para datasets locais e prototipacao controlada
- risk: medio por acesso direto a arquivos
- adoption_status: future_readonly_local
- install_now: false
- required_sandbox: file allowlist, read-only mount
- owner_core: future_srv_core

### browser/puppeteer

- purpose: browser automation e scraping
- why useful: alguns clientes ja suportam esse padrao para navegacao automatizada
- risk: alto por prompt injection, session bleed e exfiltracao
- adoption_status: rejected_now
- install_now: false
- required_sandbox: strong browser isolation, outbound control, no secrets
- owner_core: external_reference

### github

- purpose: operacoes de repositorio e API GitHub
- why useful: issues, PRs, metadata e automacao dev
- risk: medio_alto se write for exposto fora de PR/gate
- adoption_status: future_readonly_or_pr_only
- install_now: false
- required_sandbox: app scope minimo, PR-only write, audit
- owner_core: github_plugin_first

## RAG and semantic specific

### qdrant MCP or custom adapter

- purpose: busca vetorial e recall semantico
- why useful: natural para RAG e recuperacao por embeddings
- risk: medio por filtros de tenant e metadata serem faceis de errar
- adoption_status: custom_adapter_preferred
- install_now: false
- required_sandbox: metadata filters, tenant filters, audit
- owner_core: rag-core

### postgres read-only views

- purpose: servir catalogos, chunks, joins e citacoes de forma SQL segura
- why useful: mais controlavel que acesso amplo ao banco
- risk: medio se sem view/RLS/timeouts
- adoption_status: preferred_for_structured_rag
- install_now: false
- required_sandbox: readonly role, views only, RLS, query budget
- owner_core: rag-core

### rag-core-mcp proprio

- purpose: camada canonica para catalogo, chunks, citacoes e evals
- why useful: preserva filtros, citacoes e policy num unico contrato nosso
- risk: medio de implementacao, menor que expor varias fontes diretamente
- adoption_status: preferred
- install_now: false
- required_sandbox: internal allowlist and trace audit
- owner_core: future_srv_core

## Fontes primarias e de referencia

- MCP SDK index: https://modelcontextprotocol.io/docs/sdk
- MCP Python SDK: https://github.com/modelcontextprotocol/python-sdk
- MCP TypeScript SDK: https://ts.sdk.modelcontextprotocol.io/
- MCP reference servers: https://github.com/modelcontextprotocol/servers
- MCP Registry about: https://modelcontextprotocol.io/registry/about
- Official MCP Registry: https://prod.registry.modelcontextprotocol.io/
- FastMCP docs: https://gofastmcp.com/
- ToolHive: https://github.com/stacklok/toolhive
- MXCP: https://github.com/raw-labs/mxcp
- GitHub MCP overview: https://docs.github.com/en/copilot/concepts/context/mcp
