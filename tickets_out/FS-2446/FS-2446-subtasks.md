# Sub-Tasks Generated from FS-2446

## Overview
This document tracks all test scenarios generated from JIRA ticket FS-2446: "Remove Historical Buying Guide Blocks and Migrate Link to Server-Side".

Ticket Requirements:
1. Remove "besoin d'aide pour choisir" block pointing to historical buying guides
2. Remove CEL v0 block from KWREF pages
3. Remove CEL v1 block (only on Archi EN for 3000 KWREFs)
4. Move link to historical buying guides from JavaScript (next to H1) to server-side implementation

---

## Sub-Tasks Summary

| Sub-Task ID | Scenario Summary | Tags | Feature File | Priority |
|-------------|------------------|------|--------------|----------|
| FS-2446-1 | Remove "besoin d'aide pour choisir" block from KWREF pages | @critical @smoke | FS-2446_critical.feature | High |
| FS-2446-2 | Remove CEL v0 block from KWREF pages | @critical @smoke | FS-2446_critical.feature | High |
| FS-2446-3 | Remove CEL v1 block from Archi EN KWREF pages | @critical | FS-2446_critical.feature | High |
| FS-2446-4 | Move link to historical buying guides to server-side | @critical | FS-2446_critical.feature | High |
| FS-2446-5 | Verify new buying guide page behavior_regression | @critical @smoke | FS-2446_critical.feature | High |
PAS A FAIRE | FS-2446-6 | Verify block removal from all affected KWREF types | @boundary | FS-2446_boundary.feature | Medium |
PAS A FAIRE | FS-2446-7 | Verify CEL v1 removal from all 3000 KWREFs on Archi EN | @boundary | FS-2446_boundary.feature | Medium |
| FS-2446-8 | Verify link handles special characters and edge case URLs | @boundary | FS-2446_boundary.feature | Medium |
PAS A FAIRE | FS-2446-9 | Verify JavaScript link is completely removed | @boundary | FS-2446_boundary.feature | Medium |
| FS-2446-10 | Verify block removal leaves no orphaned DOM elements | @boundary | FS-2446_boundary.feature | Medium |

---

## Tag Breakdown

### @critical (5 scenarios)
High-priority test scenarios that must pass before deployment:
- FS-2446-1: Remove "besoin d'aide pour choisir" block
- FS-2446-2: Remove CEL v0 block
- FS-2446-3: Remove CEL v1 block
- FS-2446-4: Move link to server-side
- FS-2446-5: Verify server-side link functionality

### @smoke (3 scenarios)
Quick sanity tests for core functionality:
- FS-2446-1: Block removal visibility
- FS-2446-2: CEL v0 block removal
- FS-2446-5: Server-side link access

### @boundary (5 scenarios)
Edge cases and boundary condition testing:
- FS-2446-6: Comprehensive block removal coverage
- FS-2446-7: CEL v1 removal from all 3000 KWREFs
- FS-2446-8: Special characters and URL edge cases
- FS-2446-9: Complete JavaScript removal verification
- FS-2446-10: DOM cleanup verification

---

## Feature Files Generated

### FS-2446_critical.feature
Contains 5 critical and smoke test scenarios validating:
- Removal of "besoin d'aide pour choisir" block
- Removal of CEL v0 block
- Removal of CEL v1 block (Archi EN)
- Server-side link migration
- Server-side link functionality

### FS-2446_boundary.feature
Contains 5 boundary test scenarios validating:
- Block removal across all affected KWREF types
- CEL v1 removal completeness (3000 KWREFs)
- Link behavior with special characters and edge case URLs
- Complete JavaScript implementation removal
- DOM cleanup and layout integrity

---

## Implementation Notes

### Part 1: "besoin d'aide pour choisir" Block Removal
- Affects: Multiple KWREF pages
- Status: To be removed completely
- Related: Guides moved to FS-2447 (WordPress migration)

### Part 2: CEL v0 Block Removal
- Affects: Bottom of KWREF pages
- Status: To be removed completely
- Related: Related dev tickets FS-1509, FS-1146

### Part 3: CEL v1 Block Removal
- Affects: Archi EN architecture only
- Count: 3000 KWREFs
- Status: To be removed completely

### Part 4: Link Migration to Server-Side
- Current: JavaScript implementation next to H1
- Target: Server-side HTML rendering
- Destination: WordPress-hosted historical buying guides
- Decision: Approved by Guillaume

---

## Related Tickets

- **FS-2442**: Guide d'achat IA - back création bdd (En attente recette)
- **FS-2443**: Guide d'achat IA - front (EN_COURS)
- **FS-2444**: CEL IA - back/front (À faire)
- **FS-2447**: Guide d'achat historique : migration Wordpress vers Salon (À faire)
- **FS-1509**: SALON/FRONT - Conseil en ligne (CEL) - Lot 1 (À livrer)
- **FS-1146**: SALON/BACK- Conseil en ligne (CEL) - Lot 1 (À livrer)

---

## Test Execution Strategy

**Phase 1 - Smoke & Critical Tests** (FS-2446_critical.feature)
- Run first to verify core functionality
- Estimated effort: Quick validation of all 5 scenarios

**Phase 2 - Boundary Testing** (FS-2446_boundary.feature)
- Run after critical tests pass
- Validates edge cases and completeness
- Estimated effort: Medium, some scenarios require sample data

**Total Test Coverage**: 10 scenarios across 2 feature files
