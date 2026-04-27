Feature: Visibilite de la carte de repartition des distributeurs (BOP-835)
  As a fabricant
  I want parametrer l'affichage de la carte de repartition de mes distributeurs
  So that je controle la visibilite de mon reseau de vente

  @critical @smoke
  Scenario: Afficher la carte de repartition lorsque l'option est activee
    Given le fabricant a active l'affichage de la carte de repartition
    And le client consulte la page depuis un contexte hors Chine
    And des distributeurs sont rattaches a la societe
    When la page du reseau commercial est affichee
    Then la carte de repartition des distributeurs est visible
    And le reseau des distributeurs est affiche sur la carte

  @critical
  Scenario: Afficher les informations du distributeur au survol d'un picto
    Given la carte de repartition des distributeurs est visible
    And un distributeur est positionne sur la carte
    When le client survole le picto du distributeur
    Then le nom du distributeur est affiche
    And son adresse postale est affichee
    And le pays du distributeur est affiche

  @critical
  Scenario: Afficher la maison mere sur la carte
    Given la carte de repartition des distributeurs est visible
    When la carte est chargee
    Then la maison mere est affichee sur la carte
