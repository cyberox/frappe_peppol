# Roadmap (proposed)

No milestones are completed. No delivery dates are promised.

1. Discovery: inspect ERPGulf and ALYF source, licenses, tests and reuse potential; verify current OpenPeppol artifacts and Belgian rules; compare provider sandbox/API/cost/capabilities; select target Frappe versions and license with owner. Exit: reviewed ADRs and requirements.
   - Focused follow-up: review [provider costs and contracts](docs/research/PROVIDERS.md), [engineering and licensing](docs/research/ENGINEERING.md), and proposed ADR updates. Confirm the v16 baseline, license, artifact distribution and provider evaluation priority with the owner.
2. Offline foundation: scaffold app and CI; canonical model, ERPNext sales mapping, Belgian tax scenarios, UBL invoices/credit notes and local validation. Exit: synthetic fixtures pass pinned official validation rules and reconcile totals.
3. Outbound transport: implement one approved provider, participant discovery, durable queue, retries and status reconciliation. Exit: sandbox delivery evidence and failure/retry tests.
4. Inbound transport: authenticated callbacks or polling, deduplication, archive and draft purchase invoices. Exit: sandbox round-trip, duplicate and malicious XML tests.
5. Production readiness: permission/security review, migration and backup/restore tests, observability, installation docs and legal/compliance review. Exit: explicit owner approval and provider production onboarding.
6. Community expansion: second provider to prove abstraction, additional country profiles and contributor documentation.

Suggested CI: lint, unit tests, Frappe integration tests, official validation fixtures, dependency and secret scanning. Sandbox tests opt-in. Tool choices (pytest, uv, GitHub Actions, Renovate, Trivy, CodeQL, MkDocs) remain proposals.
