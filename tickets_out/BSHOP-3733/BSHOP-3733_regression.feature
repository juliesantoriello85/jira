Feature: Synchronisation des champs denormalises related-product (BSHOP-3733)
  As a equipe shop
  I want maintenir a jour les donnees companyId et MPN consolidees
  So that les vignettes recommandees restent coherentes avec les donnees source

  @regression
  Scenario: Mise a jour des champs MPN et companyId si la valeur source a change
    Given un produit consolide possede deja un companyId et un MPN dans RELATED_**.FT_Product
    And la valeur source du companyId ou du MPN a change
    When le batch SHOP-RELATED-BATCH reconsolide les donnees du produit
    Then les champs companyId et MPN sont mis a jour avec les nouvelles valeurs source

  @regression
  Scenario: Ne pas ecraser un champ inchange lorsqu'un seul des deux champs evolue
    Given un produit consolide possede deja un companyId et un MPN dans RELATED_**.FT_Product
    And seule la valeur source du companyId ou du MPN a change
    When le batch SHOP-RELATED-BATCH reconsolide les donnees du produit
    Then seul le champ dont la source a change est mis a jour
    And l'autre champ conserve sa valeur precedente

  @regression
  Scenario: Preserver les autres donnees related-product apres ajout du companyId et du MPN
    Given un produit consolide contient deja les autres champs attendus dans RELATED_**.FT_Product
    When le batch SHOP-RELATED-BATCH enrichit le produit avec le companyId et le MPN
    Then les autres donnees related-product restent inchangees
    And l'ajout du companyId et du MPN ne supprime aucun champ existant

  @regression
  Scenario: Rester idempotent quand le batch est rejoue sans changement de source
    Given un produit a deja ete consolide avec un companyId et un MPN a jour
    And aucune valeur source n'a change depuis la derniere consolidation
    When le batch SHOP-RELATED-BATCH rejoue la consolidation du produit
    Then les donnees related-product restent identiques apres le rejeu
