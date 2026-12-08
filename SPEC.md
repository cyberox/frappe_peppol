# Product specification

## Scope
Confirmed intent: fully open-source software. Working design baseline (subject to owner approval): self-hosted Frappe app, ERPNext integration, provider independence, Belgium first, inbound/outbound billing. No own access point operation in initial scope.

## Functional requirements (proposed)
| ID | Requirement | Acceptance criterion |
|---|---|---|
| F01 | Company-specific configuration | Authorized users configure participant identifiers, environment and provider; secrets never appear in logs |
| F02 | Outbound invoices and credit notes | Submitted ERPNext sales documents map to UBL 2.1 Invoice/CreditNote with correct references and totals |
| F03 | Offline validation | XML schema and applicable EN 16931/Peppol BIS rules run locally; actionable errors block dispatch |
| F04 | Participant discovery | Check recipient capability for the intended document/process; distinguish not found from lookup failure |
| F05 | Transport | Send validated immutable payload via configured adapter; persist correlation and provider IDs |
| F06 | Status | Reconcile provider status; distinguish API acceptance, delivery and business acceptance where supported |
| F07 | Inbound | Retrieve authenticated documents, validate, deduplicate and create reviewable drafts; quarantine invalid or unmatched documents |
| F08 | Archive | Retain original XML and transmission evidence with restricted access and configurable retention |
| F09 | Offline use | Export and import XML without a provider account |
| F10 | Localization | Support Belgian identifiers and applicable tax categories, exemptions, reverse charge, allowances and rounding based on verified rules |

## Non-functional requirements
Preferred initial baseline, pending final approval: Frappe v16 and ERPNext v16, a self-hosted native app with a Frappe-independent Python core, local UBL processing and database-backed outbox and inbox.

Multi-company isolation, secure credential storage, auditable transitions, durable asynchronous processing, bounded retries, reproducible tests, documented installation and upgrade paths. No automatic financial posting of incoming invoices. No silent monetary adjustments. Support only explicitly tested Frappe/ERPNext versions.

## Open questions
License; target versions; first provider; supported currencies and tax scenarios; retention obligations; inbound matching and attachment policy; provider capability differences; deployment and migration strategy. Verify Belgian legal scope and current rules independently.
