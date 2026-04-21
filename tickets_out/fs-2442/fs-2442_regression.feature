Feature: AI-Generated Buying Guide - Regression Tests (FS-2442)
  As a release manager
  I want to ensure previously fixed issues remain resolved
  So that system stability is maintained across releases

  @regression
  Scenario: JSON validation format consistency across versions
    Given a JSON format has been established and validated
    When the validation logic is updated or modified
    Then previously passing JSON files should still pass validation
    And the JSON structure requirements should remain backward compatible
    And all historical records should remain valid

  @regression
  Scenario: Database table creation idempotency
    Given a database table for buying guides already exists
    When the one-shot script runs again
    Then the table should not be recreated
    And existing data should remain intact
    And no duplicate tables should be created

  @regression
  Scenario: Moderation flag persistence after database updates
    Given a guide has been marked as disabled (moderation = false)
    When the database is updated with new buying guide records
    Then the previously moderated guide should remain disabled
    And the moderation status should not be reset
    And the guide should still be excluded from results

  @regression
  Scenario: CEL block identification consistency
    Given multiple buying guides have been created with CEL markers
    When content is retrieved for KWREF pages
    Then all CEL blocks should be correctly identified
    And no CEL content should be mixed with guide-only content
    And the CEL extraction should remain consistent

  @regression
  Scenario: HTML tag preservation through database operations
    Given a JSON file contains properly formatted HTML tags
    When the content is inserted and retrieved from the database
    Then all HTML tags should be preserved exactly as stored
    And no tags should be escaped or modified
    And SEO structure should remain intact

  @regression
  Scenario: One-shot script transaction rollback on failure
    Given a JSON file has invalid data in one of multiple records
    When the one-shot script encounters an error mid-processing
    Then the entire transaction should roll back
    And no partial data should be committed to the database
    And the error should be logged with details

  @regression
  Scenario: Vertical field consistency validation
    Given multiple buying guides from different verticals are stored
    When a query retrieves guides by vertical
    Then the vertical field should match the stored value
    And no cross-vertical contamination should occur
    And vertical filtering should work correctly

  @regression
  Scenario: Language field consistency across guides
    Given buying guides exist in multiple languages
    When a language-specific query is executed
    Then only guides in the requested language should be returned
    And language codes should be consistent across all records
    And no language field should be null or undefined

  @regression
  Scenario: One-shot script execution logs and audit trail
    Given the one-shot script has executed successfully
    When execution details are reviewed
    Then a complete audit trail should exist with timestamp
    And all inserted records should be traceable
    And no silent failures should occur
    And execution metrics should be available for review

  @regression
  Scenario: JSON structure validation against approved schema
    Given a schema has been approved by stakeholders
    When new JSON files are validated
    Then validation should strictly enforce the approved schema
    And no deviations should be silently accepted
    And validation errors should reference the schema requirement
