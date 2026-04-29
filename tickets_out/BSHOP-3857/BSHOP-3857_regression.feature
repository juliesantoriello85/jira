Feature: Non-regression de la journalisation passerelles (BSHOP-3857)
  As a equipe technique shopBack
  I want garder des logs homogenes et fiables lors des erreurs et rejeux
  So that les analyses techniques restent possibles sans rupture de format

  @regression
  Scenario: Journaliser un timeout Similarity Prompt comme echec bloquant
    Given l'etape Similarity Prompt depasse le delai attendu pour un candidat
    When le timeout est detecte
    Then un log est enregistre au niveau ERROR
    And le log contient le status "FAILED"
    And le log contient l'erreur de timeout
    And le log reste correle avec correlationId, shopProductId et candidateId

  @regression
  Scenario: Journaliser un timeout Vision comme echec bloquant
    Given l'etape Vision OpenAI depasse le delai attendu pour un candidat
    When le timeout est detecte
    Then un log est enregistre au niveau ERROR
    And le log contient le status "FAILED"
    And le log contient error avec la valeur "timeout"
    And le log reste correle avec correlationId, shopProductId et candidateId

  @regression
  Scenario: Preserver un format de log homogene entre les etapes du batch
    Given un meme run gatewayJob execute la recherche full text, Similarity Prompt, Vision et propagation EAN
    When les logs des differentes etapes sont collectes pour analyse
    Then chaque log contient les identifiants de correlation applicables
    And les niveaux INFO, WARNING et ERROR respectent la gravite definie par la story
    And les champs metier attendus pour chaque etape restent stables entre deux executions du batch
