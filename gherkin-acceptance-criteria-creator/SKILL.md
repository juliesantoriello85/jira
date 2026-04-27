---
name: gherkin-acceptance-criteria-creator
description: Generate Gherkin feature files and local acceptance-criteria tracking documents from Jira tickets. Use when Codex needs to read ticket requirements, create scenario coverage in `jira/tickets_out/[TICKET-ID]/`, categorize scenarios by tags such as `@critical`, `@smoke`, `@boundary`, and `@regression`, write the Jira-facing acceptance criteria in French, and archive the processed ticket input.
---

# Gherkin Acceptance Criteria Creator

Generate Gherkin scenarios and local acceptance-criteria tracking artifacts from Jira ticket inputs.

## Required First Step

- Read [context.md](../context.md) before every run.
- Treat [context.md](../context.md) as the shared source of truth for the `jira/` workspace layout and cross-skill workflow.
- Respect the ownership split: this workflow creates `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`, and the Jira import workflow reuses that same file.

## Shared Workspace Folders

This skill works against the shared `jira/` workspace:

- `jira/tickets_in/` for ticket inputs
- `jira/tickets_out/[TICKET-ID]/` for generated feature files, acceptance-criteria summaries, and processing logs for one processed ticket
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
- If Jira already contains acceptance criteria child issues for the ticket, reuse their French wording as anchors for the local handoff document.
- Do not stop at the already-existing Jira acceptance criteria when they cover only part of the QA scope.

## Output Artifacts

Before writing outputs, create or reuse the ticket-specific output folder:

- `jira/tickets_out/[TICKET-ID]/`

Generate, as needed, inside that folder:

- `[TICKET-ID]_critical.feature`
- `[TICKET-ID]_boundary.feature`
- `[TICKET-ID]_smoke.feature`
- `[TICKET-ID]_regression.feature`
- `[TICKET-ID]-acceptance-criteria.md`
- `[TICKET-ID]-processing.log`

Do not generate duplicate variants of `[TICKET-ID]-acceptance-criteria.md`.
If the file already exists for the current ticket and this run is refining the same generated coverage, update it in place.
Do not scatter files for the same ticket directly under `jira/tickets_out/`; keep them grouped in the matching subfolder.
Do not rename or rewrite historical `-subtasks.md` artifacts that belong to previously processed tickets.

## Scenario Rules

- Create focused, independent Gherkin scenarios.
- Use valid `Given / When / Then` syntax.
- Keep the step keywords in English: `Given`, `When`, `Then`, `And`.
- Write the step content in French.
- Assertions must describe the expected outcome in French, not in English.
- Do not mix English assertions with French acceptance criteria in the same scenario.
- Create one local acceptance-criteria row per scenario.
- The acceptance-criteria summary used for Jira must be written in French.
- Do not translate the Jira-facing French criterion back into English during later imports.
- When a ticket already has Jira acceptance criteria, preserve their intent and wording where relevant, but expand the local suite into a fuller QA-oriented test set.
- In that case, explicitly look for missing boundary and regression coverage before finalizing the ticket outputs.
- Add boundary scenarios when the ticket implies behavior for missing data, empty values, partial inputs, unsupported states, or other edge conditions.
- Add regression scenarios when the ticket implies update logic, synchronization, denormalization, replay/idempotency, payload stability, or a risk of breaking existing fields or behavior.
- If the existing Jira acceptance criteria are already exhaustive, keep the same scope; otherwise extend them with the missing QA scenarios locally.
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

## Acceptance Criteria Tracking Document

Use `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` to capture:

- acceptance-criteria ids such as `FS-2443-1`
- French acceptance-criteria summaries intended for Jira
- tags
- source feature files
- priorities
- optionally created Jira keys if they are added later by another workflow

Keep this file compact because it is the handoff artifact for the Jira import step.
Prefer this structure:

1. Title
2. Short overview limited to a few lines
3. One canonical `Acceptance Criteria Summary` table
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
- If the local suite was expanded beyond the existing Jira acceptance criteria, log that the QA-oriented scope was widened and summarize the added boundary/regression themes.

## Archive Workflow

After successful generation:

1. Confirm the expected output artifacts exist.
2. Move the processed ticket input from `jira/tickets_in/` to `jira/tickets_archive/`.
3. Leave `jira/tickets_in/` containing only unprocessed work.

Do not reprocess archived tickets unless the user explicitly asks for it.

## End-to-End Handoff

When the user wants the full flow with Jira import after generation:

1. Generate the feature files and `[TICKET-ID]-acceptance-criteria.md` once.
2. Use that existing markdown file as the sole source for the import step.
3. Do not regenerate the acceptance-criteria markdown after Jira keys are created; update the same file in place if traceability needs to be added.

## Related Files

- The generated `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` files can later be consumed by the sibling `jira-import-acceptance-criteria` skill.
