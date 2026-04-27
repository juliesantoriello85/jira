Feature: Robustesse de la consolidation related-product (BSHOP-3733)
  As a equipe shop
  I want gerer proprement les donnees source incompletes
  So that la consolidation related-product reste fiable

  @boundary
  Scenario: Consolider le produit meme si le companyId de la marque est absent
    Given le batch SHOP-RELATED-BATCH consolide un produit lie a une marque
    And la marque ne possede pas de companyId dans BRAND_**.FT_Brand
    When les donnees related-product sont publiees pour le produit
    Then la consolidation du produit est terminee sans erreur
    And le payload related-product reste exploitable par le front

  @boundary
  Scenario: Consolider le produit meme si le MPN est absent dans la source DJUST
    Given le batch SHOP-RELATED-BATCH consolide un produit dont le variant DJUST ne contient pas de MPN
    When les donnees related-product sont publiees pour le produit
    Then la consolidation du produit est terminee sans erreur
    And le payload related-product reste exploitable par le front
