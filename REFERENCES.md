# References and research backlog

These links were discussed in the planning conversation. They have not been independently re-audited for this handoff; verify current content, versions and licenses before relying on them.

- [DropBars OpenERP 7 Peppol case study](https://dropbars.be/blog/peppol-openerp-7-claude-code/): architectural lessons, provider abstraction and Belgian edge cases; not a normative specification.
- [ERPGulf e-invoice](https://github.com/ERPGulf/einvoice_erpgulf): potential reference or reuse candidate. Prior discussion identified A-Cube as the Belgian adapter; verify current implementation, webhook authentication, sandbox and production status.
- [ALYF EU E-Invoice](https://github.com/alyf-de/eu_einvoice/): XML handling and validation reference; prior discussion identified CII rather than UBL/Peppol transport as its scope. Recheck.
- [OpenPeppol BIS Billing](https://docs.peppol.eu/poacc/billing/3.0/): normative billing rules and validation artifacts; pin the applicable release.
- [Belgian e-invoicing portal](https://efactuur.belgium.be/): verify legal scope, exceptions and obligations.
- [Frappe Framework](https://docs.frappe.io/framework), [ERPNext](https://github.com/frappe/erpnext), [Frappe Docker](https://github.com/frappe/frappe_docker): framework integration and deployment.
- [Dolibarr](https://github.com/Dolibarr/dolibarr), [Peppibar](https://wiki.dolibarr.org/index.php/Module_Peppibar): comparative research into existing integrations.

Maintain a record of source URL, release/commit, retrieval date, license and findings during discovery. Do not copy third-party code without compatibility and attribution review.
