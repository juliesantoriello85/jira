Feature: AI Buying Guide SEO Sitemaps - Critical Functionality (FS-2470)
  As a search engine crawler
  I want to access properly formatted XML sitemaps for buying guides
  So that I can index all guide pages efficiently

  @critical @smoke
  Scenario: Generate XML sitemap for each supported language with buying guide URLs
    Given there are supported languages in the system
    When the sitemap generation process runs
    Then an XML sitemap file is created for each supported language
    And each sitemap contains URLs for all active buying guides in that language
    And the sitemap follows the standard XML sitemap protocol

  @critical
  Scenario: Include all active buying guides in the appropriate language sitemaps
    Given there are active buying guides for multiple languages
    When the sitemap generation process runs
    Then all active buying guides are included in their respective language sitemaps
    And inactive guides are not included
    And each guide URL is correctly formatted

  @critical
  Scenario: Ensure generated sitemaps are valid XML format
    Given the sitemap generation process has run
    When the generated sitemap files are validated
    Then all sitemap files are valid XML documents
    And they conform to the sitemap XML schema
    And no XML parsing errors occur

  @critical @smoke
  Scenario: Integrate language-specific sitemaps into the main 3W sitemap
    Given language-specific sitemap files have been generated
    When the main 3W sitemap is updated
    Then references to the language-specific sitemaps are included in the main sitemap
    And the main sitemap remains valid XML
    And search engines can discover the buying guide sitemaps
