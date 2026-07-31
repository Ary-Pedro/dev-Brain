# Graph Report - .  (2026-07-30)

## Corpus Check
- 230 files · ~486,830 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 800 nodes · 1524 edges · 99 communities (70 shown, 29 thin omitted)
- Extraction: 67% EXTRACTED · 33% INFERRED · 0% AMBIGUOUS · INFERRED: 496 edges (avg confidence: 0.59)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- [[_COMMUNITY_Community 0|Community 0]]
- [[_COMMUNITY_Community 1|Community 1]]
- [[_COMMUNITY_Community 2|Community 2]]
- [[_COMMUNITY_Community 3|Community 3]]
- [[_COMMUNITY_Community 4|Community 4]]
- [[_COMMUNITY_Community 5|Community 5]]
- [[_COMMUNITY_Community 6|Community 6]]
- [[_COMMUNITY_Community 7|Community 7]]
- [[_COMMUNITY_Community 8|Community 8]]
- [[_COMMUNITY_Community 9|Community 9]]
- [[_COMMUNITY_Community 10|Community 10]]
- [[_COMMUNITY_Community 11|Community 11]]
- [[_COMMUNITY_Community 12|Community 12]]
- [[_COMMUNITY_Community 13|Community 13]]
- [[_COMMUNITY_Community 14|Community 14]]
- [[_COMMUNITY_Community 15|Community 15]]
- [[_COMMUNITY_Community 16|Community 16]]
- [[_COMMUNITY_Community 17|Community 17]]
- [[_COMMUNITY_Community 18|Community 18]]
- [[_COMMUNITY_Community 19|Community 19]]
- [[_COMMUNITY_Community 20|Community 20]]
- [[_COMMUNITY_Community 21|Community 21]]
- [[_COMMUNITY_Community 22|Community 22]]
- [[_COMMUNITY_Community 23|Community 23]]
- [[_COMMUNITY_Community 24|Community 24]]
- [[_COMMUNITY_Community 25|Community 25]]
- [[_COMMUNITY_Community 26|Community 26]]
- [[_COMMUNITY_Community 27|Community 27]]
- [[_COMMUNITY_Community 28|Community 28]]
- [[_COMMUNITY_Community 29|Community 29]]
- [[_COMMUNITY_Community 30|Community 30]]
- [[_COMMUNITY_Community 31|Community 31]]
- [[_COMMUNITY_Community 32|Community 32]]
- [[_COMMUNITY_Community 33|Community 33]]
- [[_COMMUNITY_Community 34|Community 34]]
- [[_COMMUNITY_Community 35|Community 35]]
- [[_COMMUNITY_Community 36|Community 36]]
- [[_COMMUNITY_Community 37|Community 37]]
- [[_COMMUNITY_Community 38|Community 38]]
- [[_COMMUNITY_Community 39|Community 39]]
- [[_COMMUNITY_Community 40|Community 40]]
- [[_COMMUNITY_Community 41|Community 41]]
- [[_COMMUNITY_Community 42|Community 42]]
- [[_COMMUNITY_Community 46|Community 46]]
- [[_COMMUNITY_Community 47|Community 47]]
- [[_COMMUNITY_Community 48|Community 48]]
- [[_COMMUNITY_Community 49|Community 49]]
- [[_COMMUNITY_Community 50|Community 50]]
- [[_COMMUNITY_Community 51|Community 51]]
- [[_COMMUNITY_Community 52|Community 52]]
- [[_COMMUNITY_Community 53|Community 53]]
- [[_COMMUNITY_Community 54|Community 54]]
- [[_COMMUNITY_Community 55|Community 55]]
- [[_COMMUNITY_Community 56|Community 56]]
- [[_COMMUNITY_Community 57|Community 57]]
- [[_COMMUNITY_Community 58|Community 58]]
- [[_COMMUNITY_Community 60|Community 60]]
- [[_COMMUNITY_Community 61|Community 61]]
- [[_COMMUNITY_Community 62|Community 62]]
- [[_COMMUNITY_Community 64|Community 64]]
- [[_COMMUNITY_Community 65|Community 65]]
- [[_COMMUNITY_Community 66|Community 66]]
- [[_COMMUNITY_Community 67|Community 67]]
- [[_COMMUNITY_Community 68|Community 68]]
- [[_COMMUNITY_Community 70|Community 70]]

## God Nodes (most connected - your core abstractions)
1. `SignupForm` - 100 edges
2. `PreSignUpForm` - 49 edges
3. `PipedriveSender` - 49 edges
4. `GatekeeperService` - 43 edges
5. `NazgulService` - 41 edges
6. `PipedriveClient` - 36 edges
7. `_base_pf_data()` - 34 edges
8. `MixFreeEmailForm` - 32 edges
9. `PaymentForm` - 30 edges
10. `ReportAbuseForm` - 30 edges

## Surprising Connections (you probably didn't know these)
- `test_send_portal_signup_onboarding_raises_on_http_error()` --calls--> `GatekeeperService`  [INFERRED]
  /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/tests/unit/test_gatekeeper_onboarding.py → /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/portal/gatekeeper_service.py
- `test_send_portal_signup_onboarding_uses_internal_token_header()` --calls--> `GatekeeperService`  [INFERRED]
  /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/tests/unit/test_gatekeeper_onboarding.py → /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/portal/gatekeeper_service.py
- `get_sites_from_panel()` --calls--> `get_objects()`  [INFERRED]
  /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/configuration/tasks.py → /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/portal/utils.py
- `LeadFormMixin` --uses--> `PipedriveSender`  [INFERRED]
  /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/landing_page/views.py → /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/portal/pipedrive_service.py
- `BaseLandingPagePlansView` --uses--> `PipedriveSender`  [INFERRED]
  /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/landing_page/views.py → /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/portal/pipedrive_service.py

## Import Cycles
- 1-file cycle: `/home/pedroczar/devSpace/mailerWeb/mailerweb-portal/products/management/commands/get_plans_price.py -> /home/pedroczar/devSpace/mailerWeb/mailerweb-portal/products/management/commands/get_plans_price.py`

## Communities (99 total, 29 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.09
Nodes (50): FormView, test_pipedrive_get_persons(), LandingPageView, SuccessView, MixFreeEmailForm, PaymentForm, PreSignUpForm, A Django form for pre-signup user validation.     Fields:         username (Char (+42 more)

### Community 1 - "Community 1"
Cohesion: 0.06
Nodes (30): Form, Any, build_form_debug_message(), create_account(), create_message_generic(), format_assunto_label(), get_mix_free_product_identifiers(), Cria uma nova conta através de uma requisição POST para a API (LambdaFunction at (+22 more)

### Community 2 - "Community 2"
Cohesion: 0.09
Nodes (36): A(), Ae(), B(), Be(), c(), $e(), ee(), F() (+28 more)

### Community 3 - "Community 3"
Cohesion: 0.07
Nodes (16): CMSPlugin, Site, Category, ConsumptionCycle, Group, Meta, Product, ProductGroupDisplay (+8 more)

### Community 4 - "Community 4"
Cohesion: 0.08
Nodes (12): Formulário de registro completo (Pessoa Física ou Jurídica).      Valida os dado, Valida o nome completo para pessoa física.          Garante que o campo não está, Valida a data de nascimento para pessoa física.          Garante que a data é ob, Valida a razão social para pessoa jurídica.          Garante que o campo não est, Valida o nome fantasia para pessoa jurídica.          Garante que o campo não es, Valida o número de telefone.          Remove caracteres não numéricos e garante, Valida o CEP.          Remove caracteres não numéricos e garante que o CEP possu, Valida o endereço.          Garante que o campo não está vazio e possui pelo men (+4 more)

### Community 5 - "Community 5"
Cohesion: 0.12
Nodes (18): Valida o nome de usuário.          Garante que o username é obrigatório, possui, add_a_transaction_to_a_invoice(), add_months(), check_exists(), create_customer_on_panel(), create_invoice_from_transactions(), create_object(), create_service_discount_on_panel() (+10 more)

### Community 6 - "Community 6"
Cohesion: 0.14
Nodes (19): Category, Command, fetch_price_payloads(), Synchronise groups, products, categories, resources and prices with the remote p, Print a green-styled success message., Synchronise ProductPrice entries from the buffered payload., Synchronise Resource objects from the remote panel., Synchronise ProductResource mappings from the remote panel. (+11 more)

### Community 7 - "Community 7"
Cohesion: 0.16
Nodes (10): DetailView, HelpCategoryAdmin, HelpPostAdmin, HelpCategory, HelpPost, Meta, HelpCenterView, HelpPostDetailView (+2 more)

### Community 8 - "Community 8"
Cohesion: 0.12
Nodes (14): _base_pf_data(), Rejeita nome sem sobrenome., Rejeita nome contendo numeros., Rejeita nome contendo caracteres especiais invalidos., Aceita nome com acentos., Aceita nome com hifen., Rejeita parte do nome com menos de 2 caracteres., Remove espacos extras e normaliza o nome. (+6 more)

### Community 9 - "Community 9"
Cohesion: 0.09
Nodes (15): _base_pj_data(), Nao valida person_name quando aba ativa e juridica., Testes para SignupForm.clean_corporate_name., Aceita razao social valida., Rejeita razao social vazia para pessoa juridica., Rejeita razao social com menos de 2 caracteres., Nao valida corporate_name quando aba ativa e fisica., Testes para SignupForm.clean_business_name. (+7 more)

### Community 10 - "Community 10"
Cohesion: 0.15
Nodes (16): $(), cardCvcElement, cardExpiryElement, cardNumberElement, elements, getCardOwner(), handleRegisterPaymentMethod(), requestByPaymentMethod() (+8 more)

### Community 11 - "Community 11"
Cohesion: 0.13
Nodes (10): Any, Lock, Resolve email, person and deal context with MF/PP session fallback.          Arg, Execute an HTTP request to the Pipedrive API.          Args:             method:, Ensure a person exists in Pipedrive and return its ID.          Looks up by emai, Persist resolved person/deal data back into the session.          Only updates w, Create or update a person and deal in Pipedrive.          Resolves MF/PP session, Create or update a resource and return its ID.          Uses PUT when ``entity_i (+2 more)

### Community 12 - "Community 12"
Cohesion: 0.13
Nodes (10): GatekeeperOnboardingError, Raised when the secondary Gatekeeper onboarding call fails., RuntimeError, _attach_session(), _product_resource(), test_build_portal_signup_onboarding_payload_for_company(), test_build_portal_signup_onboarding_payload_for_person(), test_send_portal_signup_onboarding_raises_on_http_error() (+2 more)

### Community 13 - "Community 13"
Cohesion: 0.11
Nodes (10): CategoryAdmin, GroupAdmin, Media, ProductAdmin, ProductPriceInline, ProductResourceInline, ProductTablePriceAdmin, ResourceAdmin (+2 more)

### Community 14 - "Community 14"
Cohesion: 0.16
Nodes (6): CMSSitemap, BaseSitemap, BlogSitemap, CMSSitemapWrapper, HelpCenterSitemap, StaticViewSitemap

### Community 15 - "Community 15"
Cohesion: 0.22
Nodes (8): BaseLandingPagePlansView, BaseLandingPageView, LandingPageEmailView, LandingPageMixFree, LandingPageWhatsappView, LeadFormMixin, Creates a lead and handles duplicates, returning (success, error)., remove_zeros()

### Community 16 - "Community 16"
Cohesion: 0.19
Nodes (7): CMSPluginBase, HeroSection, HeroSectionPluginModel, LeadLandingPage, Meta, CategoriesDisplayPlugin, ProductGroupDisplayPlugin

### Community 17 - "Community 17"
Cohesion: 0.22
Nodes (7): CustomPost, Meta, CustomPostDetailView, CustomPostListView, Post, PostDetailView, PostListView

### Community 18 - "Community 18"
Cohesion: 0.29
Nodes (6): _BaseAddress, ClientIPResolver, get_client_ip(), Parse a textual token that may include ports, quotes, or hyphenated reverse DNS., Return True for globally routable addresses., Return the first public IP found in the provided header values.

### Community 19 - "Community 19"
Cohesion: 0.23
Nodes (4): ManifestFilesMixin, S3Boto3Storage, ManifestS3BotoStorage, Storage S3 com Manifest para cache busting (para staging e/ou production).

### Community 20 - "Community 20"
Cohesion: 0.20
Nodes (7): BaseInlineFormSet, Meta, PageFormSet, ProductForm, ProductPriceForm, ProductResourceForm, ProductSelectForm

### Community 21 - "Community 21"
Cohesion: 0.24
Nodes (5): get_sites_from_panel(), Decimal, compare_objects(), load_from_json(), get_plans_from_panel()

### Community 22 - "Community 22"
Cohesion: 0.20
Nodes (6): Testes para SignupForm.clean_phone., Aceita telefone celular com 11 digitos., Aceita telefone fixo com 10 digitos., Rejeita telefone com menos de 10 digitos., Rejeita telefone vazio., TestCleanPhone

### Community 23 - "Community 23"
Cohesion: 0.20
Nodes (6): Testes para PreSignUpForm.clean_username., Aceita username alfanumerico valido., Rejeita username contendo espacos., Rejeita username contendo caracteres especiais invalidos., Aceita username com hifens e underscores., TestCleanUsername

### Community 24 - "Community 24"
Cohesion: 0.22
Nodes (8): cardHolderName, cardNameInput, cardNumber, cardNumberDisplay, cvvDisplay, cvvInput, displayValidity, validityInput

### Community 25 - "Community 25"
Cohesion: 0.25
Nodes (4): AppConfig, HelpcenterConfig, LandingPageConfig, PortalConfig

### Community 26 - "Community 26"
Cohesion: 0.32
Nodes (4): MiddlewareMixin, CustomErrorMiddleware, PartnerMiddleware, Middleware for generic HTTP error handling.     - 400 and 401: specific messages

### Community 27 - "Community 27"
Cohesion: 0.25
Nodes (5): Testes unitarios para validacoes do SignupForm e PreSignUpForm.  Cobre as valida, Testes para SignupForm.clean_city., Aceita cidade valida., Rejeita cidade com menos de 2 caracteres., TestCleanCity

### Community 28 - "Community 28"
Cohesion: 0.25
Nodes (5): Testes para SignupForm.clean_address., Aceita endereco valido., Rejeita endereco com menos de 3 caracteres., Rejeita endereco vazio., TestCleanAddress

### Community 29 - "Community 29"
Cohesion: 0.25
Nodes (5): Testes para SignupForm.clean_birth_date., Aceita data de nascimento valida., Rejeita data de nascimento vazia para pessoa fisica., Rejeita data em formato invalido., TestCleanBirthDate

### Community 30 - "Community 30"
Cohesion: 0.48
Nodes (6): generate_comece_agora_data(), generate_report_abuse_data(), generate_support_data(), run1(), run2(), Playwright

### Community 31 - "Community 31"
Cohesion: 0.29
Nodes (4): Testes para SignupForm.clean_zip_code., Aceita CEP valido com 8 digitos., Rejeita CEP com menos de 8 digitos., TestCleanZipCode

### Community 32 - "Community 32"
Cohesion: 0.29
Nodes (4): Testes para SignupForm.clean_state., Rejeita UF inexistente., Aceita UF em minusculas e converte para maiusculas., TestCleanState

### Community 33 - "Community 33"
Cohesion: 0.33
Nodes (4): This file demonstrates writing tests using the unittest module. These will pass, Tests that 1 + 1 always equals 2., SimpleTest, TestCase

### Community 34 - "Community 34"
Cohesion: 0.33
Nodes (4): Testes para SignupForm.clean_neighborhood., Aceita bairro valido., Rejeita bairro com menos de 2 caracteres., TestCleanNeighborhood

### Community 36 - "Community 36"
Cohesion: 0.50
Nodes (3): Currency, Meta, Site

## Knowledge Gaps
- **55 isolated node(s):** `Meta`, `CurrencyAdmin`, `SiteAdmin`, `Migration`, `Meta` (+50 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `SignupForm` connect `Community 4` to `Community 0`, `Community 32`, `Community 34`, `Community 8`, `Community 9`, `Community 22`, `Community 23`, `Community 27`, `Community 28`, `Community 29`, `Community 31`?**
  _High betweenness centrality (0.160) - this node is a cross-community bridge._
- **Why does `Decimal` connect `Community 21` to `Community 0`, `Community 1`, `Community 5`, `Community 6`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Why does `get_plans_from_panel()` connect `Community 21` to `Community 3`, `Community 5`?**
  _High betweenness centrality (0.069) - this node is a cross-community bridge._
- **Are the 79 inferred relationships involving `SignupForm` (e.g. with `RecaptchaV3Mixin` and `AboutMlsenderView`) actually correct?**
  _`SignupForm` has 79 INFERRED edges - model-reasoned connections that need verification._
- **Are the 44 inferred relationships involving `PreSignUpForm` (e.g. with `RecaptchaV3Mixin` and `AboutMlsenderView`) actually correct?**
  _`PreSignUpForm` has 44 INFERRED edges - model-reasoned connections that need verification._
- **Are the 40 inferred relationships involving `PipedriveSender` (e.g. with `BaseLandingPagePlansView` and `BaseLandingPageView`) actually correct?**
  _`PipedriveSender` has 40 INFERRED edges - model-reasoned connections that need verification._
- **Are the 32 inferred relationships involving `GatekeeperService` (e.g. with `AboutMlsenderView` and `AboutUsView`) actually correct?**
  _`GatekeeperService` has 32 INFERRED edges - model-reasoned connections that need verification._