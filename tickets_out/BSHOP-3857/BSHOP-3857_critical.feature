Feature: Journalisation structuree du batch SHOP-GATEWAY-BATCH gatewayJob (BSHOP-3857)
  As a equipe technique shopBack
  I want disposer de logs complets, structures et homogenes sur gatewayJob
  So that les traitements passerelles restent tracables, monitorables et analysables

  @critical @smoke
  Scenario: Produire des logs correlables pour chaque traitement normal du batch
    Given un run du batch SHOP-GATEWAY-BATCH gatewayJob traite un produit shop
    When une etape du traitement produit un log de fonctionnement normal
    Then le log est enregistre au niveau INFO
    And le log contient le correlationId du run
    And le log contient le shopProductId du produit traite
    And le log est consultable pour le suivi du projet passerelles

  @critical
  Scenario: Journaliser tous les candidats de la recherche full text
    Given l'etape de recherche full text trouve des candidats pour un shopProductId
    When les resultats bruts de la recherche sont journalises
    Then le log contient la liste complete des candidats sans limite
    And chaque candidat contient productId shop, model, concept, label, brand et score
    And le log contient sortedBy avec la valeur "score desc"

  @critical
  Scenario: Journaliser les decisions de Similarity Prompt
    Given l'etape Similarity Prompt evalue un candidat pour un produit shop
    When la decision IA textuelle est journalisee
    Then le log contient shopProductId et candidateId
    And le log contient exact ou line, score et explanation
    And le log contient le modelUsed utilise par OpenAI

  @critical
  Scenario: Journaliser les decisions de Vision OpenAI
    Given l'etape Vision OpenAI compare un produit shop avec un candidat
    When la decision visuelle est journalisee
    Then le log contient shopProductId et candidateId
    And le log contient Score, sameProductVisual et reason
    And le log contient le modelUsed utilise par OpenAI Vision

  @critical
  Scenario: Journaliser une propagation EAN effectuee
    Given un produit salon apparie en EXACT ne possede pas encore l'EAN du produit shop
    When l'EAN shop est propage vers le produit salon
    Then un log est enregistre au niveau INFO
    And le log contient shopProductId, salonProductId, eanShop, eanSalon et typeMatching EXACT
    And le log contient le status SUCCESS
