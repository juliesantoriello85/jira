# Jira Shared Context

Read this file before every run of any skill in the `jira/` workspace.

## Workspace Layout

The `jira/` folder has two roles:

- shared ticket artifacts in:
  - `jira/tickets_in/`
  - `jira/tickets_out/`
  - `jira/tickets_archive/`
- sibling skill folders in:
  - `jira/gherkin-acceptance-criteria-creator/`
  - `jira/jira-import-acceptance-criteria/`

Treat the ticket folders as shared workspace data, not as private files owned by a single skill.

## Workflow Model

The standard flow is:

1. Start from a Jira ticket source or local ticket file.
2. Generate local Gherkin feature files and `[TICKET-ID]-acceptance-criteria.md`.
3. Store generated artifacts in `jira/tickets_out/[TICKET-ID]/`.
4. Archive processed inputs in `jira/tickets_archive/`.
5. Optionally import the local acceptance-criteria definitions into live Jira as child issues.

The `gherkin-acceptance-criteria-creator` skill owns step 2 through step 4.
The `jira-import-acceptance-criteria` skill owns step 5.

## Ownership Boundaries

- `gherkin-acceptance-criteria-creator` is the only workflow that generates `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`.
- `jira-import-acceptance-criteria` must reuse the existing `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` and must not regenerate it from the ticket or from Jira.
- In an end-to-end run that chains both workflows, create the acceptance-criteria markdown once during generation, then pass that same file to the Jira import step.
- If `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` already exists for the current ticket, update that file in place when needed instead of creating alternate copies or duplicate variants.
- Do not retro-rename or normalize previously processed `jira/tickets_out/` ticket folders just to match the new workflow naming.
- Each processed ticket must have its own folder under `jira/tickets_out/` named after the ticket id.

## Naming Conventions

- Keep ticket ids in filenames and folder names, for example:
  - `jira/tickets_out/FS-2443/`
  - `jira/tickets_out/FS-2443/FS-2443_critical.feature`
  - `jira/tickets_out/FS-2443/FS-2443_boundary.feature`
  - `jira/tickets_out/FS-2443/FS-2443-acceptance-criteria.md`
  - `jira/tickets_out/FS-2443/FS-2443-processing.log`
- Legacy processed tickets may still contain `-subtasks.md`; leave those historical artifacts unchanged unless the user explicitly asks to migrate a specific ticket.
- Preserve existing ticket ids and scenario ids when updating files.
- Do not silently rename ticket artifacts unless the user asks for it.

## Jira Ground Rules

- Prefer Jira as the source of truth when the local ticket input is incomplete.
- Do not invent requirements that are not supported by the ticket or the generated artifacts.
- Jira-facing acceptance criteria must stay in French when they are imported as Jira child issues.
- If a Jira ticket already has acceptance criteria child issues, treat them as a baseline wording source, not as the final test scope.
- When existing Jira acceptance criteria already cover only the happy path or a partial scope, expand the local generated suite with relevant QA-oriented boundary and regression scenarios.
- Prefer adding missing resilience, update-behavior, and non-regression checks when they are strongly implied by the ticket design, data flow, or linked implementation notes.
- Do not create duplicate Jira acceptance criteria if matching child issues already exist.
- Prefer partial success with clear logging over silent failure.

## Local Traceability

Whenever a workflow updates ticket outputs, keep traceability current:

- update the relevant `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`
- update or append the relevant `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-processing.log`
- record blockers, skipped items, duplicates, or deferred scope clearly

## Token Optimization Rules

- Read only the minimum shared context needed for the current step.
- Treat `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` as the handoff artifact between the two workflows.
- Keep the handoff markdown compact: a short overview, one canonical summary table, and optional import results only.
- Do not duplicate scenario catalogs, tag breakdowns, test strategy, or long narrative summaries inside `-acceptance-criteria.md` when the same information already exists in the `.feature` files or processing log.
- Even when the handoff markdown stays compact, the generated `.feature` files should still include fuller QA-oriented coverage when the ticket context justifies it.
- During Jira import, read the referenced `.feature` file only for rows that still need Jira creation and only to extract the matching scenario body.
- Keep `-processing.log` append-only and concise; log deltas, results, and blockers rather than restating the full ticket content on every step.

## Safety

- Do not delete archived ticket history unless the user explicitly asks.
- Do not overwrite shared ticket artifacts without checking whether they belong to the current ticket.
- If a file layout change would affect both skills, update both skills so they stay aligned with this shared context.
