---
type: note
scope: mailerweb
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: graphify
status: active
confidence: high
last_verified: 2026-07-30
token_policy: summary-first
tags: [graph, code, mailerweb-panel-v2]
aliases: [mailerweb-panel-v2-graph]
---

# mailerweb-panel-v2 — grafo de código

> Estrutura real do código (graphify, AST). **32490 nós · 53748 arestas · 2031 módulos**.
> Mapa do projeto: [[mailerweb-panel-v2]] · relatório bruto: `graph/mailerweb-panel-v2/GRAPH_REPORT.md` · grafo: `graph/mailerweb-panel-v2/graph.json`.

## Módulos (comunidades, nomeadas pela pasta dominante)

| Módulo                | Nós | Pastas                                                           | Exemplos                                                                                    |
| --------------------- | --- | ---------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| **apps/integrations** | 440 | apps/integrations (127), apps/ai_engine (112), apps/metrics (59) | `TenantsClient`, `IsTenantUser`, `APIView`, `IsTenantAdmin`                                 |
| **frontend**          | 382 | frontend (382)                                                   | `useToast()`, `useConfirm()`, `useAuth()`, `ConfirmDialog.jsx`                              |
| **apps/webhooks**     | 370 | apps/webhooks (95), apps/billing (93), apps/core (69)            | `ContactsClient`, `MessagingClient`, `ChatClient`, `AccountsClient`                         |
| **apps/automations**  | 365 | apps/automations (61), apps/crm (39), apps/accounts (36)         | `.reverse()`, `TestCRMViews`, `test_admin_contacts_views.py`, `ManualTaskViewSetTests`      |
| **apps/messaging**    | 340 | apps/messaging (108), apps/contacts (72), apps/webhooks (39)     | `EventBus`, `BillingClient`, `TenantBaseModel`, `AIClient`                                  |
| **frontend**          | 325 | frontend (325)                                                   | `campaigns.js`, `WaTemplateFormModal.jsx`, `ABTestBuilder.jsx`, `CampaignReport.jsx`        |
| **apps/igaming**      | 270 | apps/igaming (63), apps/ai_engine (32), apps/integrations (29)   | `TenantFactory()`, `ContactFactory()`, `ResellerFactory()`, `InstanceFactory()`             |
| **frontend**          | 239 | frontend (239)                                                   | `index.js`, `Modal.jsx`, `Modal()`, `LoadingState.jsx`                                      |
| **apps/accounts**     | 171 | apps/accounts (111), apps/messaging (13), apps/community (11)    | `UserFactory()`, `AdminUserFactory()`, `TestUserAPI`, `initialize_default_roles()`          |
| **apps/contacts**     | 168 | apps/contacts (81), apps/chat (26), apps/crm (26)                | `APITestCase`, `ContactViewSetMixin`, `test_contact_actions.py`, `PipelineActionTest`       |
| **apps/automations**  | 166 | apps/automations (30), apps/campaigns (27), apps/contacts (25)   | `TestCase`, `TestTenantIsolationClients`, `ABTestingServiceTests`, `ABQuotaValidationTests` |
| **frontend**          | 164 | frontend (164)                                                   | `ContactDetailModal.jsx`, `AdminClientsPage.jsx`, `ContactsTab.jsx`, `index.js`             |
| **frontend**          | 163 | frontend (163)                                                   | `client.js`, `admin.js`, `adminApi`, `AdminHelpdeskPage.jsx`                                |
| **frontend**          | 159 | frontend (159)                                                   | `api`, `media.js`, `NodePropertiesPanel.jsx`, `mediaApi`                                    |
| **apps/affiliates**   | 155 | apps/affiliates (152), apps/accounts (3)                         | `Affiliate`, `AffiliateProgram`, `Referral`, `Commission`                                   |

## Hubs (god nodes — maior conectividade)

| Símbolo | Grau | Arquivo |
|---------|------|---------|
| `TestCase` | 856 | `` |
| `TenantFactory()` | 526 | `apps/core/tests/factories.py` |
| `index.js` | 455 | `frontend/src/services/api/index.js` |
| `useToast()` | 362 | `frontend/src/components/ui/ToastProvider.jsx` |
| `.reverse()` | 360 | `apps/campaigns/migrations/0043_populate_strategy.py` |
| `EventBus` | 334 | `apps/core/event_bus.py` |
| `TenantsClient` | 268 | `apps/webhooks/clients/tenants.py` |
| `BillingClient` | 238 | `apps/webhooks/clients/billing.py` |
| `AutomationEngine` | 231 | `apps/automations/engine.py` |
| `UserFactory()` | 222 | `apps/core/tests/factories.py` |
| `ToastProvider.jsx` | 213 | `frontend/src/components/ui/ToastProvider.jsx` |
| `ContactsClient` | 200 | `apps/webhooks/clients/contacts.py` |

> Hub com grau muito alto + nome genérico = candidato a quebrar em peças menores (ver [[_strategy]]).

<!-- @user:start -->
## 🧠 Leitura arquitetural

Os módulos dominantes confirmam o desenho **SOA-monolito** que o mapa promete, e mostram onde ele vaza. Os dois maiores módulos não são apps puros: `apps/billing` (341 nós) arrasta `apps/core`, `apps/webhooks` e `apps/campaigns` junto, e `apps/integrations` (323) mistura `apps/metrics` (94!) e `apps/accounts` (43). Isso é o efeito esperado da camada `clients/` — `MessagingClient`, `ContactsClient`, `TenantsClient`, `BillingClient` aparecem como pontes entre apps — mas a presença de `AsaasAdapter` simultaneamente em billing **e** integrations sugere adaptador de pagamento (Asaas/Kiwify/Hotmart) sem dono claro de fronteira. O frontend se fragmenta em quatro comunidades coerentes por feature (design-system `ToastProvider`/`Modal`, wizard de campanhas, auth/sessões, services/api), o que é saudável.

Sobre os hubs de maior grau: a maioria é **coesão saudável, não god-object**. `TestCase` (538) e `APITestCase` (107) são ruído de teste; `TenantFactory()` (416) e `UserFactory()` (167) são fixtures centrais — alto grau é natural e desejável. `EventBus` (330, `apps/core/event_bus.py`) é o ponto de desacoplamento por design do Strangler Fig — grau alto aqui é o objetivo, não o problema. `Tenant` (270) e `TenantBaseModel` (141) são a espinha multi-tenant; idem. Os candidatos reais a vigiar são **`apps/automations/engine.py::AutomationEngine`** (197) e **`frontend/src/services/api/index.js`** (361, reexport barrel) — grau alto + responsabilidade concentrada.

- **`AutomationEngine` (grau 197)** é o god-object mais provável: motor de regras costuma acumular parsing, avaliação de condições, execução de ações e agendamento. Vale fatiar em executor + registry de ações + avaliador de condições. Ver [[python-django]] (services finos) e [[performance]] (motor no hot-path de envio).
- **`frontend/src/services/api/index.js` (grau 361)** é barrel de reexport: grau inflado artificialmente, baixo risco semântico, mas vira gargalo de bundle/HMR. Considerar imports diretos por domínio. Ver [[typescript-next]].
- **Risco de acoplamento**: `apps/metrics` está espalhado entre integrations, billing e campaigns (94+16+16 nós) sem módulo próprio dominante — sintoma de leitura cross-app de métricas. Auditar com `scripts/audit_cross_imports.py` / `lint-imports` e garantir que métricas fluam via `EventBus`, não por import direto. Ver [[code-style]] e regra SOA local (sem import cross-app de models).
- **`apps/igaming`** já nasce acoplado a `core`, `message_queue`, `messaging` e `ai_engine` via `IGamingEventService` — confirmar que toda integração é por evento (`events.py`/`EventBus`), não JOIN.
<!-- @user:end -->

Ver [[00-graph-index]] · padrões em [[routing]].