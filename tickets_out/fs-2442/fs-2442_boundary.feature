Feature: AI-Generated Buying Guide - Boundary Cases and Edge Cases (FS-2442)
  As a QA engineer
  I want to test boundary conditions and edge cases
  So that the system handles unusual inputs gracefully

  @boundary
  Scenario: JSON with missing KWREF id field
    Given a JSON file is received from the DQP team
    When the JSON is missing the KWREF id field
    Then the JSON validation should fail
    And an error message should be logged
    And the file should be rejected before database insertion

  @boundary
  Scenario: JSON with missing vertical field
    Given a JSON file is received from the DQP team
    When the JSON is missing the vertical field
    Then the JSON validation should fail
    And the validation error should specify the missing field
    And no database entry should be created

  @boundary
  Scenario: JSON with missing language field
    Given a JSON file is received from the DQP team
    When the JSON is missing the language field
    Then the JSON validation should fail
    And an error report should be generated
    And the file processing should halt

  @boundary
  Scenario: JSON with empty content field
    Given a JSON file is received with all required fields
    When the content field is empty or contains only whitespace
    Then the validation should fail
    And a warning should indicate insufficient content
    And the guide should not be inserted into the database

  @boundary
  Scenario: JSON with special characters in KWREF id
    Given a JSON file contains a KWREF id with special characters
    When the JSON is validated
    Then the KWREF id should be properly escaped
    And the database insertion should succeed
    And the special characters should be preserved correctly

  @boundary
  Scenario: JSON with very large content field
    Given a JSON file with extremely large content (>10MB)
    When the one-shot script processes the file
    Then the system should handle the large payload
    And all content should be stored without truncation
    And database insertion should complete within acceptable time limits

  @boundary
  Scenario: JSON with unsupported language code
    Given a JSON file contains an unsupported language code
    When the JSON validation is performed
    Then the validation should fail
    And an error should specify which language code is unsupported
    And the file should be rejected

  @boundary
  Scenario: JSON with duplicate KWREF id
    Given a KWREF id already exists in the database
    When a new JSON file with the same KWREF id is received
    Then the system should detect the duplicate
    And an error should be raised
    And the existing record should not be overwritten

  @boundary
  Scenario: JSON with malformed HTML tags in content
    Given a JSON file contains improperly formatted HTML tags
    When the JSON validation checks SEO compliance
    Then the validation should flag malformed tags
    And specific error messages should identify each tag issue
    And the file should be rejected or flagged for manual review

  @boundary
  Scenario: JSON with CEL block identifier missing
    Given a JSON file is designed to include CEL block content
    When the CEL block identifier is not present in the JSON
    Then the validation should warn about missing CEL marker
    And the file should still be accepted but flagged for review
    And content may need manual CEL block identification

  @boundary
  Scenario: Database insertion with concurrent requests
    Given multiple JSON files are submitted simultaneously
    When the one-shot script processes concurrent submissions
    Then each transaction should be isolated
    And no race conditions should occur
    And all records should be inserted with correct data

  @boundary
  Scenario: Moderation column with invalid values
    Given an update request attempts to set moderation column
    When an invalid value (neither 0 nor 1) is provided
    Then the database should reject the update
    And an error should be returned
    And the moderation state should remain unchanged
