# References and research backlog

See the [discovery record](docs/DISCOVERY.md), [provider research](docs/research/PROVIDERS.md) and [engineering research](docs/research/ENGINEERING.md) for checked evidence. Verify current versions, contracts and licensing before relying on external sources.

- [DropBars OpenERP 7 Peppol case study](https://dropbars.be/blog/peppol-openerp-7-claude-code/): architectural lessons, provider abstraction and Belgian edge cases; not a normative specification.
- [ERPGulf e-invoice](https://github.com/ERPGulf/einvoice_erpgulf): technical reference for the Belgian A-Cube adapter. See the discovery record for the pinned source and webhook findings.
- [ALYF EU E-Invoice](https://github.com/alyf-de/eu_einvoice/): XML handling and validation reference; prior discussion identified CII rather than UBL/Peppol transport as its scope. Recheck.
- [OpenPeppol BIS Billing](https://docs.peppol.eu/poacc/billing/3.0/): normative billing rules and validation artifacts; pin the applicable release.
- [Belgian e-invoicing portal](https://efactuur.belgium.be/): verify legal scope, exceptions and obligations.
- [Frappe v16 source](https://github.com/frappe/frappe/tree/version-16), [ERPNext v16 source](https://github.com/frappe/erpnext/tree/version-16), [Frappe Docker](https://github.com/frappe/frappe_docker): framework integration and deployment.
- [Dolibarr](https://github.com/Dolibarr/dolibarr), [Peppibar](https://wiki.dolibarr.org/index.php/Module_Peppibar): comparative research into existing integrations.

Record source URLs, releases or commits, retrieval dates, licenses and findings when updating research. Use ERPGulf and ALYF as technical references only during initial implementation.
