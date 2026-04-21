Feature: AI Buying Guide SEO Sitemaps - Boundary Cases (FS-2470)
  As a system administrator
  I want the sitemap generation to handle edge cases robustly
  So that the system remains stable under various conditions

  @boundary
  Scenario: Exclude inactive or draft buying guides from sitemaps
    Given there are buying guides in draft or inactive status
    When the sitemap generation process runs
    Then draft buying guides are not included in any sitemap file
    And inactive buying guides are not included in any sitemap file
    And only active guides appear in the sitemaps

  @boundary
  Scenario: Handle languages with no active buying guides gracefully
    Given a supported language exists but has no active buying guides
    When the sitemap generation process runs
    Then a sitemap file is still created for that language
    And the sitemap file is valid XML even if empty
    And no errors occur during generation

  @boundary
  Scenario: Properly encode special characters in buying guide URLs
    Given buying guide identifiers contain special characters
    When the sitemap URLs are generated
    Then special characters in URLs are properly percent-encoded
    And the encoded URLs are valid and accessible
    And the sitemap remains valid XML
