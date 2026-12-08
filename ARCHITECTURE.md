# Architecture (proposed)

```mermaid
flowchart TD
  E[ERPNext Sales and Purchase Invoices] <--> I[ERPNext mapping]
  I <--> C[Canonical billing model]
  L[Country localization] --> C
  C <--> U[UBL generation and parsing]
  U --> V[Local validation]
  V --> Q[Durable document queue and archive]
  Q <--> P[Provider interface]
  P <--> A[Authorized access point]
  A <--> N[Peppol network]
```

## Boundaries
`standards/`: UBL 2.1, EN 16931 and BIS validation; no ERPNext or provider dependencies. `localization/`: Belgian rules and identifier handling; no HTTP transport. `providers/`: adapter contracts and provider-specific API/authentication/status translation. `integrations/erpnext/`: document mapping, hooks and permissions. `core/`: canonical model, lifecycle, errors and orchestration. Frappe DocTypes and jobs provide persistence and execution. Exact package layout must follow the selected Frappe version.

## Provider contract
Proposed operations: lookup capability, submit document, query status, list/fetch inbound documents, authenticate callback. Model optional capabilities explicitly. Provider-specific onboarding and registration remain adapter concerns. Do not assume all providers support webhooks or raw UBL. A-Cube, Scrada, Peppyrus, Storecove and B2Brouter are candidates, not implemented integrations.

## Lifecycle
Outbound: draft mapping → validated immutable XML → queued → submitting → provider accepted → delivered (if evidenced). Validation failure, retryable failure, permanent failure and unknown outcome are distinct. Reconcile unknown outcomes before retry. Use stable idempotency keys and database uniqueness constraints; do not promise exactly-once external delivery.

Inbound: authenticated notification/poll → fetch original payload → archive → validate → deduplicate → map → draft purchase invoice or quarantine → human review. Scope identifiers and deduplication to company/provider as appropriate. Validate sender and recipient; do not trust webhook fields alone.

## Proposed DocTypes
Peppol Settings, Peppol Provider, Peppol Participant, Peppol Document, Peppol Transmission Attempt. Define permissions, uniqueness, retention and migrations before coding. Store original XML privately with checksums. Keep invoice data out of routine logs.

## Deployment
Keep database outbox and inbox persistence in the Frappe integration. Commit outgoing work with the originating application transaction. Persist incoming payload and deduplication state before acknowledging to the provider. Treat worker scheduling as a wake-up mechanism and reconcile pending work from the database after restart. See the [engineering follow-up](docs/research/ENGINEERING.md).

Native Frappe app rather than a separate sidecar initially. Use Frappe workers/scheduler and transactional outbox or equivalent durable enqueue mechanism. Evaluate validation runtime dependencies and Bench compatibility before choosing packaging tools.
