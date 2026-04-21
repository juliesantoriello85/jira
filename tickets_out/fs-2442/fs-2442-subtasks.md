# FS-2442 Sub-Tasks Tracking Document
## AI-Generated Buying Guide - Database Creation and JSON Validation

---

## Sub-Task Overview

This document tracks all generated sub-tasks for implementing AI-generated buying guides. Sub-tasks are organized by priority, complexity, and test coverage.

**Total Sub-Tasks Generated:** 31 test scenarios across 3 feature files

---

## Critical & Smoke Test Sub-Tasks (8 scenarios)

| Sub-Task ID | Scenario Name | Tags | Feature File | Description | Priority |
|-------------|---------------|------|--------------|-------------|----------|
| TASK-001 | Validate JSON structure with all required fields | @critical @smoke | fs-2442_critical.feature | Ensure JSON validation accepts valid payload with KWREF id, vertical, language, content | P0 |
| TASK-002 | Create database table for buying guides on first reception | @critical @smoke | fs-2442_critical.feature | Verify database table creation on first JSON reception with correct schema | P0 |
| TASK-003 | Insert buying guide data into database from valid JSON | @critical @smoke | fs-2442_critical.feature | Test one-shot script insertion of valid JSON data into database | P0 |
| TASK-004 | Add moderation column to disable individual guides | @critical | fs-2442_critical.feature | Verify moderation functionality to disable specific guides | P0 |
| TASK-005 | Identify and mark CEL block content in JSON | @critical | fs-2442_critical.feature | Confirm CEL block identification in JSON structure | P0 |
| TASK-006 | Preserve data integrity during one-shot insertion | @critical @smoke | fs-2442_critical.feature | Ensure atomic transaction and no partial records | P0 |
| TASK-007 | Validate HTML SEO tags in JSON content | @critical | fs-2442_critical.feature | Verify HTML tag structure meets SEO best practices | P0 |
| TASK-008 | Database table schema structure validation | @critical @smoke | fs-2442_critical.feature | Confirm table schema with all required columns and constraints | P0 |

---

## Boundary & Edge Case Sub-Tasks (12 scenarios)

| Sub-Task ID | Scenario Name | Tags | Feature File | Description | Priority |
|-------------|---------------|------|--------------|-------------|----------|
| TASK-009 | JSON with missing KWREF id field | @boundary | fs-2442_boundary.feature | Handle missing KWREF id validation error | P1 |
| TASK-010 | JSON with missing vertical field | @boundary | fs-2442_boundary.feature | Handle missing vertical field validation error | P1 |
| TASK-011 | JSON with missing language field | @boundary | fs-2442_boundary.feature | Handle missing language field validation error | P1 |
| TASK-012 | JSON with empty content field | @boundary | fs-2442_boundary.feature | Reject empty or whitespace-only content | P1 |
| TASK-013 | JSON with special characters in KWREF id | @boundary | fs-2442_boundary.feature | Handle special characters in KWREF id with proper escaping | P2 |
| TASK-014 | JSON with very large content field | @boundary | fs-2442_boundary.feature | Process large payloads (>10MB) without truncation | P1 |
| TASK-015 | JSON with unsupported language code | @boundary | fs-2442_boundary.feature | Reject unsupported language codes | P1 |
| TASK-016 | JSON with duplicate KWREF id | @boundary | fs-2442_boundary.feature | Detect and reject duplicate KWREF ids | P1 |
| TASK-017 | JSON with malformed HTML tags in content | @boundary | fs-2442_boundary.feature | Identify and flag malformed HTML tags | P2 |
| TASK-018 | JSON with CEL block identifier missing | @boundary | fs-2442_boundary.feature | Warn when CEL marker is missing but expected | P2 |
| TASK-019 | Database insertion with concurrent requests | @boundary | fs-2442_boundary.feature | Handle concurrent JSON submissions without race conditions | P1 |
| TASK-020 | Moderation column with invalid values | @boundary | fs-2442_boundary.feature | Reject invalid moderation column values | P2 |

---

## Regression Test Sub-Tasks (10 scenarios)

| Sub-Task ID | Scenario Name | Tags | Feature File | Description | Priority |
|-------------|---------------|------|--------------|-------------|----------|
| TASK-021 | JSON validation format consistency across versions | @regression | fs-2442_regression.feature | Ensure backward compatibility of JSON validation | P2 |
| TASK-022 | Database table creation idempotency | @regression | fs-2442_regression.feature | Verify table creation is idempotent, not recreated | P1 |
| TASK-023 | Moderation flag persistence after database updates | @regression | fs-2442_regression.feature | Confirm moderation status persists across updates | P1 |
| TASK-024 | CEL block identification consistency | @regression | fs-2442_regression.feature | Verify CEL extraction remains consistent | P1 |
| TASK-025 | HTML tag preservation through database operations | @regression | fs-2442_regression.feature | Ensure HTML tags not escaped or corrupted | P1 |
| TASK-026 | One-shot script transaction rollback on failure | @regression | fs-2442_regression.feature | Confirm transaction rollback on partial failure | P1 |
| TASK-027 | Vertical field consistency validation | @regression | fs-2442_regression.feature | Verify vertical field consistency across records | P2 |
| TASK-028 | Language field consistency across guides | @regression | fs-2442_regression.feature | Confirm language consistency in multi-language setup | P2 |
| TASK-029 | One-shot script execution logs and audit trail | @regression | fs-2442_regression.feature | Verify comprehensive audit trail and logging | P2 |
| TASK-030 | JSON structure validation against approved schema | @regression | fs-2442_regression.feature | Enforce strict schema compliance | P1 |

---

## Feature File Summary

### fs-2442_critical.feature
- **Scenarios:** 8
- **Tags:** @critical, @smoke
- **Focus:** Core functionality and main requirements
- **Test Coverage:** JSON validation, table creation, data insertion, moderation, CEL identification, SEO tags

### fs-2442_boundary.feature
- **Scenarios:** 12
- **Tags:** @boundary
- **Focus:** Edge cases and boundary conditions
- **Test Coverage:** Missing fields, empty content, special characters, large payloads, duplicates, malformed tags

### fs-2442_regression.feature
- **Scenarios:** 10
- **Tags:** @regression
- **Focus:** Stability and consistency across updates
- **Test Coverage:** Version compatibility, idempotency, data persistence, audit trails

---

## Implementation Recommendations

### Phase 1: Core Development (Critical Tasks)
1. Implement JSON validation with field requirements (TASK-001)
2. Create database table schema (TASK-002, TASK-008)
3. Implement one-shot insertion script (TASK-003, TASK-006)
4. Add moderation column logic (TASK-004)
5. Implement CEL block identification (TASK-005)
6. Validate SEO HTML tags (TASK-007)

### Phase 2: Error Handling & Validation (Boundary Tasks)
1. Add field-level validation (TASK-009, TASK-010, TASK-011, TASK-012)
2. Handle special characters (TASK-013)
3. Implement payload size handling (TASK-014)
4. Language code validation (TASK-015)
5. Duplicate detection (TASK-016)
6. HTML tag validation (TASK-017, TASK-018)
7. Concurrency handling (TASK-019)

### Phase 3: Quality Assurance (Regression Tasks)
1. Setup regression test suite
2. Implement audit logging (TASK-029)
3. Verify idempotency (TASK-022)
4. Test data consistency scenarios (TASK-023 through TASK-028)
5. Validate schema enforcement (TASK-030)

---

## Dependencies & Related Tickets

- **FS-2450:** Media handling (separate ticket)
  - TASK series related to content media integration
  - Dependent on core table creation from this ticket

- **FS-2451:** Dedicated app with new framework (separate ticket)
  - Will consume data from tables created in this ticket
  - Dependent on database schema approval

- **JSON Format Specification:** To be provided by Yann R and Djamel
  - Critical for validating TASK-001, TASK-007, TASK-030
  - Referenced in `proposition_json.txt`

- **Database Schema Diagram:** Referenced in ticket comments
  - Required for TASK-002, TASK-008 validation

---

## Test Data Requirements

### Required Test Fixtures

1. **Valid JSON Sample** (all required fields)
   - KWREF id, vertical, language, content
   - HTML SEO tags, CEL block identifier

2. **Invalid JSON Samples** (for boundary testing)
   - Missing fields (TASK-009 through TASK-011)
   - Empty/whitespace content (TASK-012)
   - Unsupported language codes (TASK-015)
   - Malformed HTML (TASK-017)

3. **Edge Case Data**
   - Special characters KWREF ids (TASK-013)
   - Large content payloads >10MB (TASK-014)
   - Concurrent submission batches (TASK-019)

4. **Database State Fixtures**
   - Pre-populated guides for regression testing
   - Moderated guide records (TASK-023)

---

## Acceptance Criteria

All sub-tasks must meet the following criteria:

- ✅ Pass corresponding Gherkin scenario in feature file
- ✅ Include proper error handling and logging
- ✅ Maintain data integrity and consistency
- ✅ Documented in code comments
- ✅ Validated against ticket requirements
- ✅ Integrated with audit trail (if applicable)
- ✅ Performance acceptable for one-shot execution

---

## Sign-off & Approval

| Role | Name | Date | Status |
|------|------|------|--------|
| Technical Lead | Djamel | - | Pending |
| Product Owner | Yann R | - | Pending |
| QA Lead | - | - | Pending |
| Release Manager | - | - | Pending |

---

## Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-04-13 | AI Scenario Generator | Initial creation - 31 test scenarios across 3 feature files |

---

## Appendix: Gherkin Tags Reference

- **@critical:** Core functionality that must work for feature completeness
- **@smoke:** Quick sanity tests for basic functionality  
- **@boundary:** Edge cases and boundary value testing
- **@regression:** Tests for known issues and consistency across updates

