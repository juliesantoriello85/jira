---
name: jira-import-subtasks
description: Import subtask definitions produced by the Jira scenario generator into live Jira subtasks. Use when Codex needs to read `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md`, create matching Jira child issues under the parent ticket, avoid duplicate subtasks, and update the local tracking artifacts with the created Jira keys.
---

# Jira Import Subtasks

Import the generated rows from `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md` into Jira as real subtasks.

## Required First Step

- Read [context.md](../context.md) before every run.
- Treat [context.md](../context.md) as the shared source of truth for the `jira/` workspace layout and cross-skill workflow.
- Reuse the existing `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md` file; this workflow must not generate a second copy.

## Use These Inputs

- Read `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md` first.
- Treat the `Sub-Tasks Summary` table as the source of truth for what to import.
- Read the referenced `.feature` file only when you need the matching Gherkin scenario body for the Jira description.
- Use the parent ticket key from the folder or filename (`jira/tickets_out/FS-2443/FS-2443-subtasks.md` -> `FS-2443`) unless the user explicitly overrides it.

If the user asks for the full end-to-end workflow and the markdown file does not exist yet, create it via the generator step first, then continue the import from that same file.
Once the file exists, do not rebuild it from Jira, from the archived ticket, or from the `.feature` files.

## Parse Only Valid Rows

- Import rows whose first cell is a real subtask identifier such as `FS-2443-1`.
- Skip rows marked as `PAS A FAIRE`, blank rows, malformed rows, or notes outside the summary table.
- For each valid row, extract:
  - local subtask id
  - scenario summary
  - tags
  - feature file
  - priority

## Validate Jira Before Creating Anything

1. Use Atlassian tools to resolve the cloud/site and fetch the parent issue.
2. Use `getJiraIssue` to confirm the parent issue exists and is not itself a subtask.
3. Read the parent issue's existing subtasks before creating new ones.
4. Use `getJiraProjectIssueTypesMetadata` and prefer the standard FS subtask issue type `Sous-tâche`.
5. Stop and explain the blocker if the project does not expose a subtask issue type compatible with the parent.

## Duplicate Safety Rules

- Never create duplicates blindly.
- Compare each planned row against existing Jira subtasks on the parent.
- Treat an existing subtask as a duplicate when its summary already matches the planned Jira summary exactly.
- If some subtasks already exist, create only the missing ones and report the skipped duplicates.
- Do not create a second local `-subtasks.md` file during duplicate checking or retry flows.

## Jira Creation Rules

- Create each Jira child issue with `createJiraIssue`.
- Use `issueTypeName: "Sous-tâche"` by default for the `FS` project.
- Set `parent` to the Jira parent ticket key.
- Use the row's scenario summary as the Jira summary.
- Put the structured context in the description:
  - local subtask id
  - parent ticket key
  - tags
  - priority from the markdown row
  - source feature file
  - source markdown file
- When possible, append the matching Gherkin scenario body from the referenced `.feature` file.
- Prefer simple labels derived from tags only when the project accepts them.
  - Example: `@critical @smoke` -> `critical`, `smoke`
- Map markdown priority conservatively.
  - `High` -> Jira priority `High`
  - `Medium` -> Jira priority `Medium`
  - `Low` -> Jira priority `Low`
- If priority or labels are rejected, retry with a minimal payload instead of failing the whole import.

## Jira Description Template

Use markdown unless the user asks for ADF.

````markdown
Imported from `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-subtasks.md`

- Local subtask ID: [LOCAL-ID]
- Parent ticket: [PARENT-KEY]
- Tags: [TAGS]
- Priority: [PRIORITY]
- Feature file: [FEATURE-FILE]

Scenario summary:
[SCENARIO SUMMARY]

Gherkin scenario:
```gherkin
[OPTIONAL MATCHING SCENARIO]
```
````

Omit the Gherkin block when the matching scenario cannot be found reliably.

## Local Traceability Updates

After successful Jira creation:

- Update the local subtask tracking markdown with the created Jira keys.
- Prefer adding a `Jira Issue` column to the `Sub-Tasks Summary` table when it does not exist yet.
- If the table is too inconsistent to edit safely, append a new `Imported Jira Issues` section mapping local subtask ids to Jira keys.
- Update or append to the processing log with:
  - import date/time
  - parent Jira ticket
  - created Jira keys
  - skipped duplicates
  - any partial failures

Keep the markdown update minimal.
Do not expand the file with repeated scenario explanations, feature summaries, or Jira payload copies.
Keep the markdown and its referenced feature files in the same ticket folder under `jira/tickets_out/[TICKET-ID]/`.

## Output Expectations

Report:

- how many subtasks were requested
- how many were created
- which ones were skipped as duplicates
- which Jira keys were created
- which local files were updated

## Notes

- Do not invent subtasks that are not present in the summary table.
- Do not delete existing Jira subtasks automatically.
- Prefer partial success with a clear report over an all-or-nothing import.
- The import step consumes the generator output; it does not recreate generator output.
