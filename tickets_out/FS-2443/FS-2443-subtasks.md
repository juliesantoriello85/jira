# Sub-Tasks Generated from FS-2443

## Overview
This document tracks the test scenarios generated from Jira ticket FS-2443: "Guide d'achat IA - front".

Ticket scope:
1. Consume the persisted buying-guide payload produced by FS-2442
2. Render the approved desktop and mobile buying-guide layouts
3. Display text, media, and content-owner data from the JSON payload
4. Add the associated KWREF link at the bottom of the guide in the same tab
5. Keep the automatic keyword-linking study outside the lot-1 critical path

---

## Sub-Tasks Summary

| Sub-Task ID | Scenario Summary | Tags | Feature File | Priority |
|-------------|------------------|------|--------------|----------|
| FS-2443-1 | Render a buying guide page from persisted FS-2442 data | @critical @smoke | FS-2443_critical.feature | High |
| FS-2443-2 | Render the approved desktop layout for the buying guide | @critical @smoke | FS-2443_critical.feature | High |
| FS-2443-3 | Render the approved mobile layout for the buying guide | @critical | FS-2443_critical.feature | High |
| FS-2443-4 | Display mixed text and media blocks from the AI payload | @critical | FS-2443_critical.feature | High |
| FS-2443-5 | Display the content owner from the JSON payload | @critical | FS-2443_critical.feature | Medium |
| FS-2443-6 | Add a bottom link toward the associated KWREF in the same tab | @critical @smoke | FS-2443_critical.feature | High |
| FS-2443-7 | Render only the guide matching the current vertical and language | @critical | FS-2443_critical.feature | High |
| FS-2443-8 | Do not display a broken guide when no active stored guide exists | @boundary | FS-2443_boundary.feature | Medium |
| FS-2443-9 | Render text sections when optional media blocks are missing | @boundary | FS-2443_boundary.feature | Medium |
| FS-2443-10 | Ignore unsupported content blocks from the AI payload gracefully | @boundary | FS-2443_boundary.feature | Medium |
| FS-2443-11 | Preserve responsive layout with long titles and large text sections | @boundary | FS-2443_boundary.feature | Medium |
| FS-2443-12 | Handle a missing content owner value without breaking metadata | @boundary | FS-2443_boundary.feature | Low |
| FS-2443-13 | Generate a valid KWREF link for identifiers that require encoding | @boundary | FS-2443_boundary.feature | Medium |
| FS-2443-14 | Keep automatic keyword linking out of the critical rendering flow | @boundary | FS-2443_boundary.feature | Low |

---

## Tag Breakdown

### @critical (7 scenarios)
High-priority scenarios validating the main frontend behavior:
- FS-2443-1: Load the stored buying-guide content for the requested context
- FS-2443-2: Respect the approved desktop structure
- FS-2443-3: Respect the approved mobile structure
- FS-2443-4: Render supported text and media blocks
- FS-2443-5: Display the content owner from payload data
- FS-2443-6: Render the KWREF link at the bottom in the same tab
- FS-2443-7: Enforce the correct vertical and language selection

### @smoke (3 scenarios)
Fast confidence checks for the most visible user flows:
- FS-2443-1: Basic guide rendering from persisted data
- FS-2443-2: Desktop layout rendering
- FS-2443-6: Bottom KWREF link behavior

### @boundary (7 scenarios)
Edge cases covering incomplete data and deferred scope:
- FS-2443-8: Missing active guide fallback
- FS-2443-9: Missing optional media
- FS-2443-10: Unsupported content block types
- FS-2443-11: Very long textual content
- FS-2443-12: Missing content owner
- FS-2443-13: KWREF identifiers requiring encoding
- FS-2443-14: Automatic keyword-linking deferred from lot 1

---

## Feature Files Generated

### FS-2443_critical.feature
Contains 7 critical-path scenarios validating:
- guide rendering from persisted data
- desktop and mobile layouts
- text and media rendering
- content-owner display
- bottom KWREF navigation
- language and vertical scoping

### FS-2443_boundary.feature
Contains 7 edge-case scenarios validating:
- missing or inactive guide fallback behavior
- optional media absence
- unsupported content block resilience
- responsive robustness with long content
- missing metadata handling
- encoded KWREF link generation
- deferred automatic keyword-linking behavior

---

## Dependencies and Notes

- Backend dependency: FS-2442 provides the persisted guide payload consumed by this frontend story
- Parent epic: FS-2441 - Guide d'achat X CEL
- The desktop and mobile mockups are the source of truth for page structure and wording
- Automatic linking from guide text to KWREF entities is captured as a study and should not block lot 1 delivery

---

## Test Execution Strategy

**Phase 1 - Smoke and critical validation** (`FS-2443_critical.feature`)
- Verify the guide can be loaded for the right context
- Confirm desktop/mobile rendering and bottom KWREF navigation
- Validate that text, media, and content-owner data are visible

**Phase 2 - Boundary validation** (`FS-2443_boundary.feature`)
- Confirm resilience when data is missing or atypical
- Validate responsive behavior with larger content
- Ensure deferred automatic-linking work does not regress the released scope

**Total Test Coverage**: 14 scenarios across 2 feature files

