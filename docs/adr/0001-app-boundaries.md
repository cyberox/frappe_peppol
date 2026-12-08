# ADR 0001: Native Frappe app and independent layers
Status: Proposed

Prefer a native Frappe app over a sidecar, with separate standards, localization, provider and ERPNext integration layers. Avoid core patches. This reduces deployment overhead but couples orchestration to Frappe; revisit if validation/runtime isolation requires a separate process.
