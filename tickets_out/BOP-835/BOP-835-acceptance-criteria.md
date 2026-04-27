# Acceptance Criteria Generated from BOP-835

## Overview
This document tracks the acceptance criteria generated from Jira ticket BOP-835: "[BOS] Afficher ou masquer la carte de repartition de mes distributeurs".

Ticket scope:
1. Permettre au fabricant de definir si la carte de repartition de ses distributeurs doit etre visible.
2. Afficher le reseau des distributeurs sur la carte quand l'option est activee.
3. Afficher au survol d'un picto le nom du distributeur, son adresse postale et son pays.
4. Afficher la maison mere sur la carte.
5. Ne pas afficher la carte pour les clients Chine.

## Acceptance Criteria Summary

| Acceptance Criteria ID | Jira Issue | Scenario Summary | Tags | Feature File | Priority |
|------------------------|------------|------------------|------|--------------|----------|
| BOP-835-1 | BOP-1085 | Afficher la carte de repartition des distributeurs lorsque l'option est activee | @critical @smoke | BOP-835_critical.feature | High |
| BOP-835-2 | BOP-1086 | Afficher le nom, l'adresse postale et le pays du distributeur au survol d'un picto | @critical | BOP-835_critical.feature | High |
| BOP-835-3 | BOP-1087 | Afficher la maison mere sur la carte de repartition | @critical | BOP-835_critical.feature | High |
| BOP-835-4 | BOP-1088 | Masquer la carte de repartition lorsque l'option d'affichage est desactivee | @boundary | BOP-835_boundary.feature | Medium |
| BOP-835-5 | BOP-1089 | Ne pas afficher la carte de repartition pour les clients Chine | @boundary | BOP-835_boundary.feature | Medium |
| BOP-835-6 | BOP-1090 | Reappliquer le choix d'affichage de la carte apres enregistrement de la configuration | @regression | BOP-835_regression.feature | Medium |
