# Coding agent instructions

Read README.md, SPEC.md, ARCHITECTURE.md, ROADMAP.md and docs/adr/ before implementation. Treat proposed decisions as proposals, not approved requirements. Ask before changing scope, selecting a license, provider or supported Frappe version.

- Keep all application features open source; no proprietary feature gates or mandatory hosted backend.
- Keep standards, localization, provider transport and ERPNext mapping separate. Never modify ERPNext core.
- Verify current official specifications and provider API contracts before implementing; do not invent endpoints, tax rules or delivery guarantees.
- Use Decimal for monetary calculations; reconcile ERP totals and reject unexplained discrepancies.
- Use secure XML parsing (no external entities, DTDs or network resolution), bounded payloads and pinned validation artifacts.
- Enforce tenant/company isolation, permissions, authenticated callbacks, secret redaction and least privilege. Never commit credentials or real invoice data.
- Use durable queues, idempotency, bounded retries and reconciliation. Never automatically submit imported purchase invoices or resend ambiguous submissions blindly.
- Use synthetic fixtures, mocked provider calls and opt-in sandbox tests. Never send live invoices in tests.
- Make small reviewable changes with tests. Report commands actually run, failures, assumptions and unresolved issues. Do not claim compliance from passing unit tests.
- Update specs and ADRs when decisions change; maintain backward-compatible migrations where practical.

Discovery and architecture approval are complete. Start implementation only when authorized, using docs/IMPLEMENTATION_HANDOFF.md and the phase boundaries in ROADMAP.md.
