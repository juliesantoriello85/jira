Feature: Historical buying guide migration decision branches (FS-2447)
  As a delivery team
  I want the open migration options to be evaluated explicitly
  So that the chosen strategy is validated before implementation starts

  @boundary
  Scenario: Assess SEO acceptance before historical guides become orphan URLs
    Given Salon no longer links to the historical buying guides
    When the migration strategy is reviewed
    Then the SEO risk of orphan URLs is explicitly assessed
    And the internal-linking impact is documented
    And product validation is required before proceeding

  @boundary
  Scenario: Preserve WordPress as the source of truth when redirect-only strategy is selected
    Given the team chooses to keep the historical guide data in WordPress
    When the redirect-only strategy is prepared
    Then the historical guide data remains stored in WordPress
    And only redirections are added for the migrated traffic path
    And WordPress remains a required dependency for the solution

  @boundary
  Scenario: Migrate historical guide data into Salon only if the full migration strategy is approved
    Given the team chooses to eliminate WordPress for historical buying guides
    When the full migration strategy is specified
    Then the historical guide data is imported into Salon-managed storage
    And media handling is included in the migration scope
    And the target solution no longer depends on WordPress to serve migrated guides
