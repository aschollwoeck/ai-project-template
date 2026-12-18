# specs/

One folder per feature: `specs/<feature-slug>/{spec.md, plan.md, tasks.md}`.
Start by copying `_templates/`. Lifecycle: draft → review → approved (human only).
When behaviour is wrong: change the spec (with a Changelog entry), re-plan, rebuild. Do not patch code against the spec.
Holdout scenarios are NOT stored here.
