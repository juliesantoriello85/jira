Feature: Historical buying guide migration stability (FS-2447)
  As a product owner
  I want lot 1 deliveries to stay isolated from the unresolved historical migration path
  So that the team does not accidentally ship partial behavior for legacy guides

  @regression
  Scenario: Keep the implementation path stable until one migration strategy is formally selected
    Given the team has not yet chosen between redirect-only and full migration
    When lot 1 changes for new buying guides are delivered
    Then no partial historical-guide migration is deployed implicitly
    And the unresolved migration decision remains visible in project tracking
    And legacy-guide handling does not change without explicit approval
