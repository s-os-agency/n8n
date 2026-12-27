# Operator Handoff

## Before continuing

- Run make validate.
- Run make health.
- Read docs/CONTROL-SURFACE.md.
- Read docs/WORKFLOW-REGISTRY.md.
- Use the existing operation-specific authorization only where it applies; do not hold ordinary work on a separate approval cycle.

## Current stack

- n8n.
- PostgreSQL.
- Redis.
- Telegram approval workflow foundation.
- Workflow validation helpers.
- Placeholder check.

## External actions requiring actual authorization

- External email.
- Payment request.
- Public publishing.
- Client-facing promise.
- Pricing change.
- External file sharing.

## Note format

Date:
Operator:
Runtime status:
Workflow status:
Unresolved external decisions (ordinary work continues):
Risks:
Next action:
