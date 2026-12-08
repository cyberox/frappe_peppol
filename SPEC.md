# Product specification

## Scope
The approved baseline is a fully open-source, self-hosted native Frappe v16 app for ERPNext v16. The project covers inbound and outbound billing, Belgium first, with internationally extensible localization and provider-independent transport. Operating an Access Point is outside initial scope.

## Functional requirements
| ID | Requirement | Acceptance criterion |
|---|---|---|
| F01 | Company-specific configuration | Authorized users configure participant identifiers, environment and provider; secrets never appear in logs |
| F02 | Outbound invoices and credit notes | Submitted ERPNext sales documents map to UBL 2.1 Invoice/CreditNote with correct references and totals |
| F03 | Offline validation | Official version-pinned XML schema and applicable EN 16931/Peppol BIS rules run locally. Actionable errors block dispatch. |
| F04 | Participant discovery | Check recipient capability for the intended document/process; distinguish not found from lookup failure |
| F05 | Transport | Send validated immutable payload via configured adapter; persist correlation and provider IDs |
| F06 | Status | Reconcile provider status; distinguish API acceptance, delivery and business acceptance where supported |
| F07 | Inbound | Retrieve authenticated documents, validate, deduplicate and create reviewable drafts; quarantine invalid or unmatched documents |
| F08 | Archive | Retain original XML and transmission evidence with restricted access and configurable retention |
| F09 | Offline use | Export and import XML without a provider account |
| F10 | Localization | Support Belgian identifiers and applicable tax categories, exemptions, reverse charge, allowances and rounding based on verified rules |

## Non-functional requirements
The Python core is independent of Frappe and ERPNext. UBL generation, parsing and validation run locally. Frappe owns database-backed outbox and inbox processing. Multi-company isolation is mandatory from the first release, including configuration, credentials, permissions, background processing, deduplication and archives. Implement the Mock Provider before any real Access Point.

Multi-company isolation, secure credential storage, auditable transitions, durable asynchronous processing, bounded retries, reproducible tests, documented installation and upgrade paths. No automatic financial posting of incoming invoices. No silent monetary adjustments. Support only explicitly tested Frappe/ERPNext versions.

## Open questions
See the [implementation handoff](docs/IMPLEMENTATION_HANDOFF.md) for verification gates. Supported currencies and fiscal scenarios, retention, inbound matching, attachment policy, first real provider and detailed deployment and migration choices remain open.
