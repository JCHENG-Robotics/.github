# ADR-0001 — Feature-level maturity registry

- Status: **Proposed** (advisory, ESS-20261211-G1) · Owner: `.github`
- Date: 2026-12-11
- Supersedes: none · Related: `docs/evidence.md`, `docs/release-management-policy.md`

## Context

The organization status vocabulary answers several different questions at once:
delivery, maturity, verification, support and deployment. A repository therefore
carries a single label such as `Experimental`, even when one capability inside it
is a mature offline tool and another is an unvalidated hardware path. Readers
cannot tell an installable, repeatable capability from an exploratory one.

`capability.yaml` is a hard, consumer-facing contract. Overloading its `status`
field would be a breaking change for existing consumers and release tooling.

## Decision

1. Add an **independent, repository-owned feature registry**
   (`<repo>/features/registry.yaml`), validated against
   `schemas/feature-registry.v1.schema.json`.
2. Model `delivery_status`, `maturity`, `verification_status`, `support_status`,
   `scope`, `revision` and `evidence` as orthogonal fields.
3. Keep existing `capability.yaml`, the release schema, tags and historical
   labels **unchanged**; the new registry is additive.
4. Provide a **read-only** auditor in `jcheng-ops` that validates registries,
   enforces advancement rules, and renders a single-source matrix.

## Alternatives considered

| Option | Verdict | Reason |
|---|---|---|
| Overload `capability.yaml.status` | Rejected | Breaking for consumers and release tooling; mixes deployment and maturity. |
| A single org-wide registry | Rejected | Removes repository ownership and invites stale cross-repo edits. |
| Per-feature registries + generated matrix | **Chosen** | Lowest blast radius; repo-owned facts; reproducible aggregation. |

## Consequences

- Consumers and release tooling are unaffected today.
- Repositories gain a new optional file; adoption is incremental.
- The matrix is generated, never hand-edited, so it cannot drift from registry
  facts.
- `stable` now has an explicit, auditable approval requirement; absence of
  approval keeps a feature at `release_candidate`.

## Non-goals

- The auditor cannot decide scientific validity of an experiment.
- This ADR does not authorize any release, tag, merge, deployment or hardware
  run.
