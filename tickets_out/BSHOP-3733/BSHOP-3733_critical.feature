Feature: Enrichissement des donnees related-product avec le companyId et le MPN (BSHOP-3733)
  As a visiteur du shop
  I want disposer du logo de marque et du MPN dans les vignettes de produits recommandes
  So that j'identifie plus facilement la marque et le modele sans degradation de performance

  @critical @smoke
  Scenario: Exposition du companyId de la marque dans l'API related-product
    Given le batch SHOP-RELATED-BATCH consolide un produit lie a une marque
    And la marque possede un companyId dans BRAND_**.FT_Brand
    When les donnees related-product sont publiees pour le produit
    Then l'API related/product/{externalId} expose le companyId de la marque

  @critical @smoke
  Scenario: Ajout automatique du champ MPN dans RELATED_**.FT_Product
    Given le variant source du produit contient une valeur de MPN dans DJUST
    When le batch SHOP-RELATED-BATCH consolide les donnees du produit
    Then le champ MPN est ajoute dans RELATED_**.FT_Product
    And l'API related/product/{externalId} expose le MPN du produit

  @critical
  Scenario: Acces direct au logo de la marque sans appel a l'API brand
    Given l'API related/product/{externalId} expose le companyId de la marque
    When le front affiche une vignette dans un carrousel de produits recommandes
    Then le logo de la marque est accessible sans appel supplementaire a l'API brand

  @critical
  Scenario: Eviter les appels supplementaires a DJUST depuis le front pour le MPN
    Given l'API related/product/{externalId} expose le MPN du produit
    When le front affiche une vignette dans un carrousel de produits recommandes
    Then le MPN est disponible sans appel supplementaire aux API DJUST
