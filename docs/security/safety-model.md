# Safety Model

ATL Terminal is designed for operator workflows where mistakes can be expensive.

## Command Risk Levels

Read-only:

- status checks
- version checks
- process listings
- log reads

Reversible state changes:

- creating a temporary file
- changing a test file
- starting a non-production diagnostic

Confirmation-required:

- deletes
- disk or filesystem changes
- broad permission changes
- package removals
- service restarts on production
- firewall, SSH, routing, or interface changes
- overwriting configs
- database deletes or migrations
- credential changes

## Secrets

Do not paste secrets into public issues, docs, screenshots, or plugin examples.
