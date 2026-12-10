# Frappe Peppol

A fully open-source, self-hosted, provider-independent Peppol e-invoicing project for Frappe v16 and ERPNext v16.

**Status:** Phase 1 scaffolding is available for review. See the [development setup](docs/DEVELOPMENT.md) and [implementation handoff](docs/IMPLEMENTATION_HANDOFF.md).

The project aims to support outbound and inbound invoices and credit notes, with Belgium as the first localization. Local UBL generation, import and validation should work without a provider subscription. Network transport requires an authorized access point and may incur external fees.

Start with [SPEC.md](SPEC.md), [ARCHITECTURE.md](ARCHITECTURE.md), [ROADMAP.md](ROADMAP.md) and [REFERENCES.md](REFERENCES.md). Coding agents must read [AGENTS.md](AGENTS.md).

Project license: [GNU Affero General Public License version 3 only](LICENSE) (`AGPL-3.0-only`). Dependencies and validation artifacts retain their own licenses. Verify redistribution rights before bundling third-party artifacts.
