# Jira Acceptance Criteria Workflow

This workspace focuses on generating and importing Jira acceptance criteria instead of generic subtasks.

For detailed workflow rules and skill boundaries, see `context.md`; that file is the source of truth.

## Main Skills

- `gherkin-acceptance-criteria-creator`: reads a ticket, generates Gherkin coverage, and writes one handoff file at `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`
- `jira-import-acceptance-criteria`: reuses that same handoff file to create only the missing Jira child issues

## Key Rules

- Keep the handoff markdown compact and update it in place.
- Acceptance criteria intended for Jira must stay in French.
- Never create a duplicate Jira acceptance criterion when the parent ticket already has a matching child issue.
- Store all generated artifacts for a ticket together under `jira/tickets_out/[TICKET-ID]/`.
- Leave previously processed `jira/tickets_out/` tickets unchanged unless a specific migration is requested.

## Typical Flow

1. Read the ticket source from `jira/tickets_in/`.
2. Generate `.feature` files plus `[TICKET-ID]-acceptance-criteria.md`.
3. Review or refine the French acceptance criteria.
4. Import only the missing Jira acceptance criteria.
5. Update the same markdown file with Jira keys and log the import in `[TICKET-ID]-processing.log`.
