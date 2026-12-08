# ADR 0004: Development containers and CI

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

Discovery compared plain Bench and container-based development.

## Decision

Use Docker-based VS Code Dev Containers and GitHub Actions.

## Alternatives considered

Plain Bench as the primary workflow or another CI platform.

## Rationale

A shared runtime helps contributors reproduce v16 development and CI.

## Positive consequences

Development and CI can share a documented baseline.

## Negative consequences

Containers add image maintenance and host compatibility work.

## Risks and verification requirements

Verify host support, clean bootstrap, image and action pins, and secret boundaries. Exact images, workflows and release controls remain open.

## Related references and ADRs

[Engineering research](../research/ENGINEERING.md) · [ADR 0001](0001-app-boundaries.md)
