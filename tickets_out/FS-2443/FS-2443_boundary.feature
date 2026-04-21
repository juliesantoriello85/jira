Feature: AI Buying Guide Frontend Rendering - Boundary Cases (FS-2443)
  As a QA engineer
  I want to validate edge cases for AI-generated buying guides
  So that the frontend stays stable when guide data is incomplete or atypical

  @boundary
  Scenario: Do not display a broken guide when no active stored guide exists
    Given no active AI-generated buying guide is available for the requested context
    When I open the buying guide page
    Then the frontend should not render a broken guide layout
    And the user should receive the configured fallback behavior
    And no stale guide content should be displayed

  @boundary
  Scenario: Render text sections when optional media blocks are missing
    Given a stored buying guide contains text sections but no media blocks
    When the frontend renders the guide
    Then the text sections should still be displayed
    And empty media placeholders should not appear
    And the page layout should remain consistent

  @boundary
  Scenario: Ignore unsupported content blocks from the AI payload gracefully
    Given the stored guide payload contains an unsupported content block type
    When the frontend renders the guide
    Then the page should continue rendering supported blocks
    And the unsupported block should not break the page
    And an implementation-specific log or monitoring signal should capture the anomaly

  @boundary
  Scenario: Preserve responsive layout with long titles and large text sections
    Given the stored guide contains unusually long headings or paragraphs
    When the guide is rendered on desktop and mobile
    Then the content should remain readable
    And layout containers should not overlap or overflow unexpectedly
    And the KWREF link should remain reachable at the end of the page

  @boundary
  Scenario: Handle a missing content owner value without breaking metadata
    Given the stored guide payload has no content owner value
    When the frontend renders the buying guide
    Then the page should not display a broken metadata label
    And the rest of the guide should still render correctly

  @boundary
  Scenario: Generate a valid KWREF link for identifiers that require encoding
    Given a buying guide is linked to a KWREF whose identifier requires URL-safe encoding
    When the bottom link is rendered
    Then the generated KWREF link should stay valid
    And the wording should still be readable to the user
    And the link should continue opening in the same tab

  @boundary
  Scenario: Keep automatic keyword linking out of the critical rendering flow
    Given automatic linking between guide text and KWREF entities has not been delivered in lot 1
    When the buying guide page is rendered
    Then the guide content should still display normally
    And the absence of automatic keyword linking should not block the release scope
    And the study can remain deferred to a later lot if implementation is too costly

