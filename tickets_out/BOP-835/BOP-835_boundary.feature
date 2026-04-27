Feature: Conditions limites de la carte distributeurs (BOP-835)
  As a fabricant
  I want cadrer les cas ou la carte doit etre visible ou masquee
  So that le comportement reste conforme aux regles metier

  @boundary
  Scenario: Masquer la carte lorsque l'option d'affichage est desactivee
    Given le fabricant a desactive l'affichage de la carte de repartition
    When la page du reseau commercial est affichee
    Then la carte de repartition des distributeurs n'est pas visible

  @boundary
  Scenario: Ne pas afficher la carte pour les clients Chine
    Given le fabricant a active l'affichage de la carte de repartition
    And le client consulte la page depuis un contexte Chine
    When la page du reseau commercial est affichee
    Then la carte de repartition des distributeurs n'est pas visible
