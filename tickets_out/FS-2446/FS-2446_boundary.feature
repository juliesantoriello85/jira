Feature: Boundary Testing for Historical Guide Blocks Removal and Server-Side Migration
  As a QA engineer
  I want to verify edge cases and boundary conditions for block removal and link migration
  So that all edge cases are properly handled

  @boundary
  Scenario: Verify "besoin d'aide pour choisir" block removal from all affected KWREF types
    Given I have a list of all KWREF pages that contained the "besoin d'aide pour choisir" block
    When I navigate to each KWREF page individually
    Then the "besoin d'aide pour choisir" block should be absent from all pages
    And no partial block markup should remain

  @boundary
  Scenario: Verify CEL v1 block is removed from all 3000 KWREFs on Archi EN
    Given there are 3000 KWREFs on Archi EN architecture with CEL v1 blocks
    When I check a representative sample across different categories
    Then all sampled KWREFs should have the CEL v1 block removed
    And no CEL v1 markup should exist on any checked page

  @boundary
  Scenario: Verify server-side link handles special characters and edge case URLs
    Given the server-side link to historical buying guides supports various KWREF URL patterns
    When a KWREF has special characters, Unicode, or encoded characters in its URL
    Then the server-side link should resolve correctly
    And the historical buying guide URL should be properly generated

  @boundary
  Scenario: Verify JavaScript link implementation is completely removed
    Given the link to historical buying guides was previously in JavaScript next to H1
    When I inspect the page source and network requests
    Then no JavaScript code should add or modify the link element
    And the link should be present only as a server-rendered HTML element
    And no duplication of the link should occur

  @boundary
  Scenario: Verify block removal does not leave orphaned DOM elements or empty containers
    Given a KWREF page with the blocks to be removed
    When the blocks are removed from the page
    Then no empty container elements should remain where the blocks were
    And page layout should not have gaps or misaligned elements
    And all CSS classes related to removed blocks should not cause styling issues
