# Roadmap

**Completed:** Discovery and owner approval of the [architecture decisions](docs/adr/README.md). Phase 1 is under review. See the [development setup](docs/DEVELOPMENT.md) for verification status and the [handoff](docs/IMPLEMENTATION_HANDOFF.md) for cross-phase verification gates.

## Phase 1 — Project scaffolding and reproducible development environment

- **Objective.** Create an installable v16 foundation contributors can reproduce.
- **Scope.** Minimal native app layout, Docker-based VS Code Dev Container and GitHub Actions.
- **Deliverables.** Documented bootstrap, pinned runtime choices and minimal CI.
- **Dependencies.** Approved ADRs and Phase 1 authorization.
- **Acceptance criteria.** Clean workspace opens the container. A fresh synthetic site installs Frappe, ERPNext and the app on the v16 pair. CI runs without provider credentials.
- **Required tests.** Clean bootstrap, app installation and CI smoke checks. Verify portable imports where the scaffold exposes them.
- **Security considerations.** Review image/action provenance, use least-privilege workflows and keep secrets and real invoice data out of fixtures.
- **Explicit exclusions.** Billing features, validator, ERP mappings, transport, publish and deployment automation.

## Phase 2 — Local validation proof of concept

- **Objective.** Prove reproducible offline official-rule validation on the target runtime.
- **Scope.** Evaluate SaxonC-HE and open-source alternatives if needed. Establish artifact acquisition, provenance, rights and isolation.
- **Deliverables.** Validation proof, version/hash manifest and documented distribution route.
- **Dependencies.** Phase 1 runtime and access to official artifacts.
- **Acceptance criteria.** Pinned UBL XSD and EN 16931/BIS rules produce actionable results offline on the target deployment platforms. Rights are verified before any bundling.
- **Required tests.** Valid and invalid synthetic Invoice/CreditNote, DTD/entity rejection, no network resolution and resource bounds.
- **Security considerations.** Restrict resource resolution and execution. Record tool and artifact licenses.
- **Explicit exclusions.** Full document core, ERP integration and provider traffic.

## Phase 3 — Frappe-independent document core

- **Objective.** Represent billing and round-trip supported XML locally.
- **Scope.** Canonical types, Decimal reconciliation, UBL parsing/generation and validation integration.
- **Deliverables.** Portable modules and synthetic fixtures.
- **Dependencies.** Phase 2 validator and artifact approach.
- **Acceptance criteria.** Core imports without Frappe or ERPNext. Supported invoices and credits validate and reconcile, with unexplained discrepancies rejected.
- **Required tests.** Round trips, amounts, allowances, invalid input and import-boundary tests.
- **Security considerations.** Bound XML processing and retain reproducible validation metadata.
- **Explicit exclusions.** Country tax assumptions, ERP hooks, provider and queues.

## Phase 4 — Belgian localization and ERPNext integration

- **Objective.** Map verified Belgian sales and purchase scenarios.
- **Scope.** Belgian rules, identifiers, ERPNext mapping and offline flows.
- **Deliverables.** Documented scenario support, exports and reviewable purchase drafts.
- **Dependencies.** Phase 3 and authoritative fiscal verification for supported scenarios.
- **Acceptance criteria.** Supported scenarios reconcile and unsupported cases are explicit. Access and drafts stay company-scoped.
- **Required tests.** Belgian invoice/credit fixtures, exemptions, rounding, permissions and wrong-company cases.
- **Security considerations.** Restrict archives and mapping actions. Keep imported purchase documents in draft.
- **Explicit exclusions.** Real network calls, automatic posting and additional country packs.

## Phase 5 — Mock Provider, outbox, inbox and transport lifecycle

- **Objective.** Prove durable transport behavior offline.
- **Scope.** Mock adapter, capability model, jobs, archive and state reconciliation.
- **Deliverables.** Database-backed inbox/outbox and common contract suite.
- **Dependencies.** Phase 4 and review of permissions and persistence design.
- **Acceptance criteria.** Mock exercises send and receive, retry and quarantine. Replays produce one logical record and ambiguous outcomes stay pending reconciliation.
- **Required tests.** Crash/restart, concurrency, duplicate callbacks, wrong recipients and cross-company access.
- **Security considerations.** Use authenticated boundaries, scoped deduplication and private evidence.
- **Explicit exclusions.** Real Access Point integration or live invoice traffic.

## Phase 6 — First real Peppol provider integration

- **Objective.** Validate one owner-selected Access Point in a sanctioned sandbox.
- **Scope.** Adapter and verified capability, authentication, statuses and evidence mapping.
- **Deliverables.** Contract evidence, synthetic sandbox round trips and operational instructions.
- **Dependencies.** Phase 5 and owner selection after entitlement, cost, DPA and API review.
- **Acceptance criteria.** Both document types complete supported flows with original payload retention and documented outcome handling.
- **Required tests.** Shared suite, sandbox tests for auth and status, timeout/reconciliation, and test environment guards.
- **Security considerations.** Use scoped rotating keys, signed callbacks or authenticated polling, and redaction.
- **Explicit exclusions.** Live sending from tests, additional providers and Access Point operation.

## Phase 7 — Production readiness and initial release

- **Objective.** Establish safe installation, upgrade and operation.
- **Scope.** Security, backup/restore, observability, licensing and release evidence.
- **Deliverables.** Installation and upgrade docs, SBOM, notices, operational runbook and release artifacts.
- **Dependencies.** Phase 6 evidence and outstanding release-gate reviews.
- **Acceptance criteria.** Owner approves release after security, migration, Belgian scope, artifact rights and production onboarding reviews.
- **Required tests.** Fresh install, migration, restore, tenant isolation, incident and queue recovery drills.
- **Security considerations.** Verify least privilege, supply-chain provenance and confidential retention and backups.
- **Explicit exclusions.** General compliance claims, second provider and broader localization.
