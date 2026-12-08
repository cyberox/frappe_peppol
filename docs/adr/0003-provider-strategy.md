# ADR 0003: Provider strategy
Status: Proposed

Evaluate Peppyrus for low-volume adoption and Scrada Full for integration fit, with A-Cube Belgium as another test-network candidate. Use a test-only offline fake and a shared contract suite. Make idempotency, exact process lookup, original UBL retrieval and callback support explicit capabilities. Require an authenticated inbound path and a documented ambiguous-send recovery procedure. See [provider research](../research/PROVIDERS.md).

Use authorized external access points via independent adapters; keep offline XML features usable without them. Select one initial provider after sandbox and contract review, then validate the abstraction with a second. Operating an own access point is out of initial scope. No provider has been selected.
