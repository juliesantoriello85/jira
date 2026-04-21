Feature: Historical buying guide migration guardrails (FS-2447)
  As a product and platform team
  I want the migration of historical buying guides to stay gated
  So that Salon does not ship an unvalidated migration path

  @critical @smoke
  Scenario: Keep historical buying guides out of Salon internal linking while migration is pending
    Given historical buying guides are still hosted on WordPress
    And the historical migration strategy has not been approved yet
    When Salon pages and navigation are reviewed
    Then no Salon link points to the historical buying guide URLs
    And the pending migration does not reintroduce internal links toward the legacy guides

  @critical
  Scenario: Block migration rollout until the project prerequisites are confirmed
    Given Guillaume has not given the go-ahead for the historical migration
    And lot 1 for new buying guides and CEL v3 is not finalized yet
    When a rollout of the historical migration is considered
    Then the migration is not released
    And the implementation remains deferred until the prerequisites are satisfied
