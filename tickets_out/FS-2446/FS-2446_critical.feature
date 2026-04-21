Feature: Remove Historical Buying Guide Blocks and Migrate Link to Server-Side
  As a user viewing KWREF pages
  I want outdated guide blocks to be removed and links moved to server-side
  So that the page is cleanly maintained and links are properly managed

  @critical @smoke
  Scenario: Verify "besoin d'aide pour choisir" block is removed from KWREF pages
    Given I navigate to a KWREF page that previously contained the "besoin d'aide pour choisir" block
    When the page loads
    Then the "besoin d'aide pour choisir" block should not be visible
    And no link pointing to historical buying guides should appear in the block location

  @critical @smoke
  Scenario: Verify CEL v0 block is removed from KWREF pages
    Given I navigate to a KWREF page with a CEL v0 block
    When the page loads
    Then the CEL v0 block should not be displayed
    And the space previously occupied by CEL v0 should be cleared

  @critical
  Scenario: Verify CEL v1 block is removed from Archi EN KWREF pages
    Given I navigate to an Archi EN KWREF page that contains a CEL v1 block
    When the page loads
    Then the CEL v1 block should not be visible
    And no CEL v1 content should be rendered on the page

  @critical @smoke
  Scenario: Move link to historical buying guides to server-side
    Given the link to historical buying guides is now served from the server-side
    When I click on the link next to the H1 on a KWREF page
    Then I should be redirected to the correct historical buying guide
    And the link should be functional and not broken

  @critical
  Scenario: Verify new buying guide page behavior_regression
    Given the user creates a new buying guide
    When the page is rendered
    Then the H1 is implemented server-side
    And there is no "Besoin d'aide pour choisir" block
