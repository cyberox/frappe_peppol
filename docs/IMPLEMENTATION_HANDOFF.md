# Implementation handoff

Frappe Peppol is a fully open-source, self-hosted billing integration for inbound and outbound structured invoices and credit notes. Discovery and architecture approval are complete. The repository contains planning, research, accepted ADRs and the project license. Implementation has yet to start.

## Approved baseline

Use Frappe v16 and ERPNext v16, a native app and an independent Python core. Keep Belgium first and localization extensible. Generate, parse and validate UBL locally using official version-pinned artifacts. Keep provider transport independent and implement the Mock Provider first. Multi-company isolation is mandatory for the first release. Use Docker-based VS Code Dev Containers and GitHub Actions. Project code uses AGPL-3.0-only. ERPGulf and ALYF are technical references only during initial implementation. [Accepted ADRs](adr/README.md)

Follow [AGENTS.md](../AGENTS.md), the [specification](../SPEC.md) and [architecture](../ARCHITECTURE.md). Enforce company boundaries and least privilege, preserve Decimal totals and immutable evidence, bound XML processing, and use synthetic data. Database-backed outbox/inbox processing belongs in Frappe. Incoming purchases remain drafts. Third-party dependencies and validation material retain their own licenses. Verify rights before bundling artifacts.

## Start Phase 1 when authorized

Use the [roadmap](../ROADMAP.md) as the scope and acceptance checklist. Phase 1 covers only minimal app scaffolding, the development container, bootstrap documentation and GitHub Actions smoke checks. Verify the selected Frappe and ERPNext v16 versions, runtime and image provenance against upstream documentation. Exercise a clean container start and installation on a synthetic test site, then verify the CI smoke job can run without provider secrets. Record commands, failures and any unverified host assumptions.

Defer the validation proof of concept, document core, Belgian mapping, provider abstraction and mock, persistence and transport implementation to their respective phases. Keep real provider selection and onboarding in Phase 6. Production deployment, credentials and live transmission are outside Phase 1.

## Open verification gates

| Gate | Evidence needed |
|---|---|
| Phase 1 runtime and tooling | Exact v16 patch versions and dependencies, host/platform support, container topology, image and action pins, and CI/CD details. Release and deployment automation require later review. |
| Phase 2 validation | SaxonC-HE compatibility on the selected Python and deployment platforms, offline isolation, artifact versions and checksums, and rights to bundle official UBL, EN 16931 and Peppol rules and generated transforms. |
| Phase 4 fiscal scope | Authoritative Belgian handling for fiscal edge cases, currencies, exemptions, reverse charge, credit notes, retention and attachments. |
| Phases 5–6 transport | Company permissions and queue schema, first real Access Point approval, API entitlements and production pricing, auth and webhook verification, idempotency guarantees, rate limits, original UBL retrieval and recovery after response loss. |
| Phase 7 distribution | Review the actual dependency lock, inherited notices, artifact redistribution and AGPL source-offer mechanics. |

See [provider research](research/PROVIDERS.md) and [engineering research](research/ENGINEERING.md). Carry uncertain facts forward as verification tasks and record decisions through the ADR process.
