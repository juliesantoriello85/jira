---
name: jira-import-acceptance-criteria
description: Import acceptance-criteria definitions produced by the Jira scenario generator into live Jira child issues. Use when Codex needs to read `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`, create matching Jira acceptance criteria under the parent ticket, avoid duplicate Jira issues, and update the local tracking artifacts with the created Jira keys.
---

# Jira Import Acceptance Criteria

Import the generated rows from `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` into Jira as real acceptance-criteria child issues.

## Required First Step

- Read [context.md](../context.md) before every run.
- Treat [context.md](../context.md) as the shared source of truth for the `jira/` workspace layout and cross-skill workflow.
- Reuse the existing `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` file; this workflow must not generate a second copy.
- Do not rewrite or rename previously processed historical files under `jira/tickets_out/` just to match the new naming.

## Use These Inputs

- Read `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md` first.
- Treat the `Acceptance Criteria Summary` table as the source of truth for what to import.
- Read the referenced `.feature` file only when you need the matching Gherkin scenario body for the Jira description.
- Use the parent ticket key from the folder or filename (`jira/tickets_out/FS-2443/FS-2443-acceptance-criteria.md` -> `FS-2443`) unless the user explicitly overrides it.

If the user asks for the full end-to-end workflow and the markdown file does not exist yet, create it via the generator step first, then continue the import from that same file.
Once the file exists, do not rebuild it from Jira, from the archived ticket, or from the `.feature` files.

## Parse Only Valid Rows

- Import rows whose first cell is a real local acceptance-criteria identifier such as `FS-2443-1`.
- Skip rows marked as `PAS A FAIRE`, blank rows, malformed rows, or notes outside the summary table.
- For each valid row, extract:
  - local acceptance-criteria id
  - French acceptance criterion summary
  - tags
  - feature file
  - priority

## Validate Jira Before Creating Anything

1. Use Atlassian tools to resolve the cloud/site and fetch the parent issue.
2. Use `getJiraIssue` to confirm the parent issue exists and is not itself a subtask.
3. Read the parent issue's existing child issues before creating new ones.
4. Use `getJiraProjectIssueTypesMetadata` and prefer an acceptance-criteria child issue type in this order when available: `Critere d'acceptation`, `Acceptance Criteria`, then `Sous-tache`.
5. Stop and explain the blocker if the project does not expose a compatible child issue type for acceptance-criteria creation.

## Duplicate Safety Rules

- Never create duplicates blindly.
- Compare each planned row against existing Jira child issues on the parent.
- Normalize both the planned French criterion summary and existing Jira summaries before comparing them: trim, collapse repeated whitespace, lowercase, and normalize accents and apostrophes.
- Treat an existing Jira issue as a duplicate when the normalized summary already matches the planned French criterion summary.
- If the local markdown already maps a row to a Jira key, never recreate that acceptance criterion.
- Re-read the parent issue immediately before creation when there is any doubt that Jira may have changed during the run.
- If some acceptance criteria already exist, create only the missing ones and report the skipped duplicates explicitly.
- Do not create a second local `-acceptance-criteria.md` file during duplicate checking or retry flows.

## Jira Creation Rules

- Create each Jira child issue with `createJiraIssue`.
- Use the resolved acceptance-criteria-compatible child issue type from Jira metadata instead of hard-coding it blindly.
- Set `parent` to the Jira parent ticket key.
- Use the row's French acceptance criterion summary as the Jira summary.
- Keep the Jira summary in French; do not translate it to English during import.
- Put the structured context in the description:
  - local acceptance-criteria id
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
Imported from `jira/tickets_out/[TICKET-ID]/[TICKET-ID]-acceptance-criteria.md`

- Local acceptance criteria ID: [LOCAL-ID]
- Parent ticket: [PARENT-KEY]
- Tags: [TAGS]
- Priority: [PRIORITY]
- Feature file: [FEATURE-FILE]

Critere d'acceptation:
[FRENCH ACCEPTANCE CRITERION]

Gherkin scenario:
```gherkin
[OPTIONAL MATCHING SCENARIO]
```
````

Omit the Gherkin block when the matching scenario cannot be found reliably.

## Local Traceability Updates

After successful Jira creation:

- Update the local acceptance-criteria tracking markdown with the created Jira keys.
- Prefer adding a `Jira Issue` column to the `Acceptance Criteria Summary` table when it does not exist yet.
- If the table is too inconsistent to edit safely, append a new `Imported Jira Issues` section mapping local acceptance-criteria ids to Jira keys.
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

- how many acceptance criteria were requested
- how many were created
- which ones were skipped as duplicates
- which Jira keys were created
- which local files were updated

## Notes

- Do not invent acceptance criteria that are not present in the summary table.
- Do not delete existing Jira child issues automatically.
- Prefer partial success with a clear report over an all-or-nothing import.
- The import step consumes the generator output; it does not recreate generator output.
