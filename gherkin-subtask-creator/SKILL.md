---
name: gherkin-subtask-creator
description: Generate Gherkin feature files and local subtask tracking documents from Jira tickets. Use when Codex needs to read ticket requirements, create scenario coverage in `jira/tickets_out/[TICKET-ID]/`, categorize scenarios by tags such as `@critical`, `@smoke`, `@boundary`, and `@regression`, and archive the processed ticket input.
---

# Gherkin Subtask Creator

Generate Gherkin scenarios and local subtask tracking artifacts from Jira ticket inputs.

## Required First Step

- Read [context.md](../context.md) before every run.
- Treat [context.md](../context.md) as the shared source of truth for the `jira/` workspace layout and cross-skill workflow.
- Respect the ownership split: this workflow creates `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md`, and the Jira import workflow reuses that same file.

## Shared Workspace Folders

This skill works against the shared `jira/` workspace:

- `jira/tickets_in/` for ticket inputs
- `jira/tickets_out/[TICKET-ID]/` for generated feature files, subtask summaries, and processing logs for one processed ticket
- `jira/tickets_archive/` for processed ticket inputs

## Input Expectations

- Read `.md`, `.txt`, or equivalent ticket source files from `jira/tickets_in/`.
- Extract:
  - ticket id and title
  - description
  - acceptance criteria
  - priority
  - additional notes, constraints, and linked scope
- If the local ticket file is only a URL or otherwise incomplete, use Jira as the authoritative source when authentication is available.

## Output Artifacts

Before writing outputs, create or reuse the ticket-specific output folder:

- `jira/tickets_out/[TICKET-ID]/`

Generate, as needed, inside that folder:

- `[TICKET-ID]_critical.feature`
- `[TICKET-ID]_boundary.feature`
- `[TICKET-ID]_smoke.feature`
- `[TICKET-ID]_regression.feature`
- `[TICKET-ID]-subtasks.md`
- `[TICKET-ID]-processing.log`

Do not generate duplicate variants of `[TICKET-ID]-subtasks.md`.
If the file already exists for the current ticket and this run is refining the same generated coverage, update it in place.
Do not scatter files for the same ticket directly under `jira/tickets_out/`; keep them grouped in the matching subfolder.

## Scenario Rules

- Create focused, independent Gherkin scenarios.
- Use valid `Given / When / Then` syntax.
- Create one local subtask row per scenario.
- Tag conservatively:
  - `@smoke` for quick sanity coverage
  - `@critical` for core release behavior
  - `@boundary` for limits, empty states, and edge cases
  - `@regression` for known problem areas or stability checks
- Use scenario outlines only when variations are genuinely repetitive and data-driven.

## Feature File Organization

- Group scenarios by file category rather than by ticket section.
- A scenario may have multiple tags, but store it in the file that best matches its main purpose.
- Keep file names prefixed with the ticket id for traceability.
- Store all generated files for one ticket together under `jira/tickets_out/[TICKET-ID]/`.

## Subtask Tracking Document

Use `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md` to capture:

- subtask ids such as `FS-2443-1`
- scenario summaries
- tags
- source feature files
- priorities
- optionally created Jira keys if they are added later by another workflow

Keep this file compact because it is the handoff artifact for the Jira import step.
Prefer this structure:

1. Title
2. Short overview limited to a few lines
3. One canonical `Sub-Tasks Summary` table
4. Optional `Imported Jira Issues` section or added Jira key column after import

Do not add large narrative sections such as tag breakdowns, feature summaries, execution strategy, dependency essays, approvals, or appendices unless the user explicitly asks for a human-readable report.

## Processing Log

Use `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-processing.log` to document:

- input source
- validation results
- requirement extraction summary
- generated files
- scenario counts
- blockers, warnings, or deferred scope

Keep the log concise and append-only.
Record what changed in this run instead of copying long ticket summaries that already exist elsewhere.

## Archive Workflow

After successful generation:

1. Confirm the expected output artifacts exist.
2. Move the processed ticket input from `jira/tickets_in/` to `jira/tickets_archive/`.
3. Leave `jira/tickets_in/` containing only unprocessed work.

Do not reprocess archived tickets unless the user explicitly asks for it.

## End-to-End Handoff

When the user wants the full flow with Jira import after generation:

1. Generate the feature files and `[TICKET-ID]-subtasks.md` once.
2. Use that existing markdown file as the sole source for the import step.
3. Do not regenerate the subtask markdown after Jira keys are created; update the same file in place if traceability needs to be added.

## Related Files

- The generated `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md` files can later be consumed by the sibling `jira-import-subtasks` skill.
