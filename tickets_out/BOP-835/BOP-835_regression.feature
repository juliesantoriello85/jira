Feature: Stabilite du parametrage d'affichage de la carte (BOP-835)
  As a fabricant
  I want conserver mon choix d'affichage de la carte
  So that le comportement reste coherent apres enregistrement

  @regression
  Scenario: Reappliquer le choix d'affichage enregistre de la carte
    Given le fabricant a defini un choix d'affichage de la carte de repartition
    When la configuration est enregistree puis reconsultee
    Then le choix d'affichage precedemment enregistre est reapplique
