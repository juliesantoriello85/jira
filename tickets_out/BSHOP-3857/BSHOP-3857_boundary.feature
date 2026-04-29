Feature: Cas particuliers de journalisation du batch SHOP-GATEWAY-BATCH gatewayJob (BSHOP-3857)
  As a equipe technique shopBack
  I want tracer les anomalies fonctionnelles et les cas sans traitement
  So that le monitoring distingue les absences de donnees des echecs bloquants

  @boundary
  Scenario: Journaliser une absence d'image pendant l'analyse Vision
    Given l'etape Vision OpenAI doit analyser un produit shop ou un candidat sans image disponible
    When l'analyse visuelle ne peut pas etre executee
    Then un log est produit pour le shopProductId et le candidateId concernes
    And le log contient le status "SKIPPED"
    And le log contient la reason "no_image_available"

  @boundary
  Scenario: Journaliser un EAN salon deja existant sans le modifier
    Given un produit salon apparie en EXACT possede deja un EAN
    When l'etape de propagation EAN detecte l'EAN existant
    Then un log est enregistre au niveau WARNING
    And le log contient shopProductId, salonProductId, eanShop, eanSalon et typeMatching EXACT
    And le log contient le status WARNING
    And l'EAN salon existant n'est pas mis a jour

  @boundary
  Scenario: Conserver un log exploitable quand la recherche full text ne retourne aucun candidat
    Given l'etape de recherche full text ne trouve aucun candidat pour un shopProductId
    When les resultats de recherche sont journalises
    Then le log reste correle avec le correlationId et le shopProductId
    And la liste des candidats est presente et vide
    And le log conserve sortedBy avec la valeur "score desc"
