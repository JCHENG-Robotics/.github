# Feature registry fixtures

- `valid/` — schema-valid registries.
- `invalid/` — schema-invalid registries (rejected by JSON Schema).
- `invalid-semantics/` — schema-valid but rejected by the `jcheng-ops maturity`
  auditor (for example, `stable` without an approved owner approval). These
  prove that a schema check alone is not sufficient for advancement.
