Feature: AI Buying Guide SEO Sitemaps - Regression Testing (FS-2470)
  As a developer
  I want to ensure new sitemap generation doesn't break existing SEO
  So that the overall site SEO functionality remains intact

  @regression
  Scenario: Verify sitemap generation does not break existing SEO functionality
    Given the existing SEO sitemaps and features are working correctly
    When the new buying guide sitemap generation is deployed and runs
    Then existing sitemap files remain accessible and valid
    And search engine crawling of other pages is not disrupted
    And no new 404 errors are introduced for existing indexed URLs
    And the main sitemap index continues to reference all expected sitemaps
