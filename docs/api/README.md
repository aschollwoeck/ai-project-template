# API reference

> ASSUMPTION: the reference is GENERATED from the source of truth, not hand-written, so it cannot drift.
> Pick one per project and put the command in `scripts/check.sh` (step "api reference up to date"):
> - HTTP APIs: OpenAPI file `docs/api/openapi.yaml` is the contract from plan.md; server code is checked against it (e.g. schemathesis, dredd, or framework-generated spec diffed with `git diff --exit-code`).
> - Libraries: generated from doc comments (TypeDoc, Sphinx/pdoc, rustdoc, DocFX) into `docs/api/`; check fails if regenerating changes files.
> - None: delete this folder and the check step.

- Contract / generated file: `<docs/api/openapi.yaml or generated folder>`
- Generate: `<command>`
- Hand-written guides (auth, errors, pagination, examples): below.

## Authentication
## Errors
## Examples
