# tests/ – automated tests

Unit, integration and end-to-end tests (the *Test paths* in `docs/ARCHITECTURE.md`, section "Repo layout").
Suggested structure: `tests/unit/`, `tests/integration/`, `tests/e2e/`, `tests/fakes/` for test doubles of external systems.
If your stack keeps tests next to the code (e.g. `*.test.ts`, Go `_test.go`), say so in the architecture overview and keep this folder for integration/e2e tests and fakes.
Holdout scenarios never go here; they live outside the repo.
Delete this README once real tests are here.
