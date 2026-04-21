Feature: AI-Generated Buying Guide - Critical Functionality (FS-2442)
  As a content manager
  I want to ensure the JSON format validation and database operations work correctly
  So that AI-generated buying guides are properly stored and can be used in the platform

  @critical @smoke
  Scenario: Validate JSON structure with all required fields
    Given I have a JSON file with valid buying guide data
    When the JSON file contains KWREF id, vertical, language, and content
    And the JSON structure includes proper HTML tags for SEO
    Then the JSON validation should pass
    And the file should be flagged as valid

  @critical @smoke
  Scenario: Create database table for buying guides on first reception
    Given the JSON structure has been validated
    When the DQP team provides the first JSON file with valid structure
    Then a new database table for buying guides should be created
    And the table schema should match the approved structure
    And the table should include KWREF id, vertical, language, content, and moderation columns

  @critical @smoke
  Scenario: Insert buying guide data into database from valid JSON
    Given a valid database table exists for buying guides
    And a JSON file with valid buying guide data has been received
    When the one-shot script processes the JSON file
    Then all data should be inserted into the database
    And the KWREF id, vertical, language, and content should be stored correctly
    And the moderation column should default to active

  @critical
  Scenario: Add moderation column to disable individual guides
    Given a buying guide exists in the database
    When a content moderator disables a specific guide
    Then the moderation column for that guide should be updated
    And the guide should no longer be displayed to end users
    And other guides should remain unaffected

  @critical
  Scenario: Identify and mark CEL block content in JSON
    Given a JSON buying guide structure has been validated
    When the JSON contains content for both buying guide and CEL block
    Then the JSON should include a marker/identifier for CEL content
    And the CEL section should be easily extractable for the KWREF pages
    And the buying guide content should remain intact and separate

  @critical @smoke
  Scenario: Preserve data integrity during one-shot insertion
    Given multiple valid JSON files are ready for processing
    When the one-shot script completes successfully
    Then all records should be inserted atomically
    And no partial records should exist in the database
    And a transaction log should confirm successful insertion

  @critical
  Scenario: Validate HTML SEO tags in JSON content
    Given a JSON file contains buying guide content
    When the content includes HTML tags for SEO (meta, headers, semantic markup)
    Then all tags should be properly formatted
    And tags should match SEO best practices standards
    And the validation should confirm SEO structure compliance

  @critical @smoke
  Scenario: Database table schema structure validation
    Given the table structure has been provided for stakeholder approval
    When the database table is created
    Then the schema should contain exactly these columns: id, kwref_id, vertical, language, content, moderation
    And each column should have the correct data type
    And primary key constraints should be enforced on kwref_id
