# ADR 0001: Native Frappe app and independent layers
Status: Proposed

The preferred baseline for review is a paired Frappe v16 and ERPNext v16 Bench. Keep billing types, Decimal calculations and local UBL generation, parsing and validation usable from Python without Frappe. Frappe owns ERP mapping, permissions, workers and database-backed outbox/inbox persistence. Keep the core in this repository until a second consumer and a stable extraction boundary exist. See [engineering research](../research/ENGINEERING.md).

Prefer a native Frappe app over a sidecar, with separate standards, localization, provider and ERPNext integration layers. Avoid core patches. This reduces deployment overhead but couples orchestration to Frappe; revisit if validation/runtime isolation requires a separate process.
