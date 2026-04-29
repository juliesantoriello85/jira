# Acceptance Criteria Generated from BSHOP-3857

## Overview
This document tracks the acceptance criteria generated from Jira ticket BSHOP-3857: "[SHOP-GATEWAY-BATCH] Logs".

Ticket scope:
1. Centraliser et normaliser les logs du batch `SHOP-GATEWAY-BATCH gatewayJob`.
2. Rendre les logs correlables via `correlationId` et `shopProductId`.
3. Journaliser les traitements normaux en INFO, les anomalies fonctionnelles en WARNING et les echecs bloquants en ERROR.
4. Couvrir les logs de recherche full text, Similarity Prompt, Vision OpenAI et propagation EAN.
5. Garder des logs consultables et exploitables pour le monitoring, le rejeu du scoring et l'analyse des performances.

## Acceptance Criteria Summary

| Acceptance Criteria ID | Jira Issue | Scenario Summary | Tags | Feature File | Priority |
|------------------------|------------|------------------|------|--------------|----------|
| BSHOP-3857-1 | BSHOP-4097 | Produire des logs correlables pour chaque traitement normal du batch | @critical @smoke | BSHOP-3857_critical.feature | High |
| BSHOP-3857-2 | BSHOP-4099 | Journaliser tous les candidats de la recherche full text sans limite avec les champs de scoring attendus | @critical | BSHOP-3857_critical.feature | High |
| BSHOP-3857-3 | BSHOP-4100 | Journaliser les decisions Similarity Prompt avec score, explication et modele utilise | @critical | BSHOP-3857_critical.feature | High |
| BSHOP-3857-4 | BSHOP-4098 | Journaliser les decisions Vision OpenAI avec score visuel, raison et modele utilise | @critical | BSHOP-3857_critical.feature | High |
| BSHOP-3857-5 | BSHOP-4101 | Journaliser une propagation EAN effectuee avec le status SUCCESS | @critical | BSHOP-3857_critical.feature | High |
| BSHOP-3857-6 | BSHOP-4102 | Journaliser une absence d'image Vision avec le status SKIPPED et la raison no_image_available | @boundary | BSHOP-3857_boundary.feature | Medium |
| BSHOP-3857-7 | BSHOP-4103 | Journaliser un EAN salon deja existant en WARNING sans le modifier | @boundary | BSHOP-3857_boundary.feature | Medium |
| BSHOP-3857-8 | BSHOP-4104 | Conserver un log exploitable quand la recherche full text ne retourne aucun candidat | @boundary | BSHOP-3857_boundary.feature | Medium |
| BSHOP-3857-9 | BSHOP-4105 | Journaliser un timeout Similarity Prompt comme echec FAILED avec erreur de timeout | @regression | BSHOP-3857_regression.feature | Medium |
| BSHOP-3857-10 | BSHOP-4106 | Journaliser un timeout Vision comme echec FAILED avec error timeout | @regression | BSHOP-3857_regression.feature | Medium |
| BSHOP-3857-11 | BSHOP-4107 | Preserver un format de log homogene entre les etapes et les executions du batch | @regression | BSHOP-3857_regression.feature | Medium |
