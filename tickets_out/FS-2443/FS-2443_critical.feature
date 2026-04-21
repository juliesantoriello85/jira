Feature: AI Buying Guide Frontend Rendering - Critical Functionality (FS-2443)
  As a salon visitor
  I want to read an AI-generated buying guide in the frontend
  So that I can access the stored guide content with the approved user experience

  @critical @smoke
  Scenario: Render a buying guide page from persisted FS-2442 data
    Given an active AI-generated buying guide exists for a KWREF, vertical, and language
    When I open the frontend page for that buying guide
    Then the page should load the persisted guide content
    And the guide should match the requested KWREF and language
    And the main buying guide structure should be visible

  @critical @smoke
  Scenario: Render the approved desktop layout for the buying guide
    Given an active AI-generated buying guide contains all expected content blocks
    When I view the page on a desktop viewport
    Then the frontend layout should match the approved desktop mockup structure
    And headings, body content, and media blocks should appear in the expected order
    And the page should remain readable without overlapping sections

  @critical
  Scenario: Render the approved mobile layout for the buying guide
    Given an active AI-generated buying guide contains all expected content blocks
    When I view the page on a mobile viewport
    Then the frontend layout should match the approved mobile mockup structure
    And the content should stack correctly for small screens
    And all text and media should stay accessible without horizontal scrolling

  @critical
  Scenario: Display mixed text and media blocks from the AI payload
    Given the stored guide content contains both text blocks and media blocks
    When the frontend renders the buying guide
    Then each supported block should be displayed in the order returned by the payload
    And text formatting should remain readable
    And media should be visible in the corresponding section

  @critical
  Scenario: Display the content owner from the JSON payload
    Given the stored guide payload includes a content owner value
    When the buying guide page is rendered
    Then the content owner should be displayed in the guide metadata
    And the displayed value should match the stored payload

  @critical @smoke
  Scenario: Add a bottom link toward the associated KWREF in the same tab
    Given a buying guide is linked to a KWREF id
    When I reach the bottom of the buying guide
    Then I should see the KWREF link wording defined by the mockup
    And the wording may use the KWREF id when required
    And selecting the link should open the associated KWREF in the same tab

  @critical
  Scenario: Render only the guide matching the current vertical and language
    Given buying guides exist for multiple verticals or languages
    When I open a specific buying guide page
    Then the frontend should render only the guide matching the current context
    And content from another vertical or language should not be displayed

