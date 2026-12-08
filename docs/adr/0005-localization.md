# ADR 0005: Belgium first with extensible localization

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

Belgian rules require verified local identifiers, taxes and exceptions.

## Decision

Deliver Belgium first. Keep country-specific policies separate from the canonical model, standards and provider transport.

## Alternatives considered

Embed Belgium rules in shared mappings or launch several countries together.

## Rationale

A discrete localization boundary limits the initial fiscal scope.

## Positive consequences

Additional country policies can evolve independently.

## Negative consequences

Each new country still needs independent validation and fixture coverage.

## Risks and verification requirements

Verify Belgian fiscal edge cases, retention, supported currencies and credit-note rules against authoritative sources before implementation.

## Related references and ADRs

[Specification](../../SPEC.md) · [Discovery](../DISCOVERY.md) · [ADR 0006](0006-validation.md)
