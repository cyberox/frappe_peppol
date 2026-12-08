# Architecture

The approved baseline is a self-hosted native app for Frappe v16 and ERPNext v16. The first release requires multi-company isolation. The Mock Provider is the first adapter. See the [accepted ADRs](docs/adr/README.md).

```mermaid
flowchart TD
  ERP[ERPNext documents] <--> MAP[ERPNext integration]
  MAP <--> CORE[Canonical Python core]
  BE[Country localization] --> CORE
  CORE <--> UBL[UBL generation and parsing]
  UBL --> RULES[Local validation]
  MAP <--> JOBS[Frappe persistence and background processing]
  JOBS --> RULES
  JOBS <--> CONTRACT[Provider abstraction]
  CONTRACT <--> MOCK[Mock Provider]
  CONTRACT <--> AP[Future Access Point adapter]
```

## Boundaries

| Area | Responsibility and dependencies |
|---|---|
| `core/` | Canonical billing types, Decimal calculations and domain errors. No Frappe, ERPNext, network transport or provider-specific fields. |
| `standards/` | UBL 2.1 generation/parsing and local XSD, EN 16931 and Peppol BIS validation against version-pinned official artifacts. Depends on portable types and vetted local resources. |
| `localization/` | Verified country-specific rules and identifier handling. Belgium first. Uses portable types and standards interfaces. |
| `providers/` | Provider contract and adapter-specific authentication, status and capability mapping. The Mock Provider implements the contract offline with deterministic outcomes. Provider semantics stay outside the canonical model and localization. |
| Frappe integration | Site and company permissions, configuration, secrets, queues, workers, inbox/outbox, restricted archive and audit trail. Calls the portable core, validator and provider contract. |
| `integrations/erpnext/` | Maps ERPNext documents and hooks to portable inputs and reviewable drafts. Uses Frappe permission and persistence boundaries. ERPNext core remains untouched. |

Package labels describe intended responsibilities. Phase 1 verifies the installable Frappe layout. A separately distributed core remains an optional future decision.

## Lifecycle and isolation

- **Outbound.** Reconcile mapped totals, persist validated immutable XML and its outbox record together, and claim work atomically. Distinguish provider acceptance, evidenced delivery and business acceptance. Record correlation and attempt history. Reconcile ambiguous submissions before retrying.
- **Inbound.** Authenticate polling or callbacks, scope routing to site/company/environment, and verify authoritative sender and recipient. Persist the original payload, hash and deduplication state before acknowledging. Validate and quarantine invalid or unmatched documents. Create reviewable purchase drafts only.
- **Recovery.** The database backs inbox/outbox durability. Worker scheduling wakes processing, and reconciliation recovers pending work after failure. Prove concurrent claims and restart behavior.
- **Access.** Scope credentials, records, deduplication, queue jobs and evidence to the relevant site and company. Enforce least privilege on interactive and background paths. Use restricted originals, bounded XML processing and redacted logs.

## Open design work

Confirm validation runtime, artifact rights, roles, schema, retention and storage design as their phases require. The provider contract should expose exact document/process lookup, submission, reconciliation and authenticated inbound, with optional capabilities declared explicitly. See [provider research](docs/research/PROVIDERS.md) and [implementation gates](docs/IMPLEMENTATION_HANDOFF.md).
