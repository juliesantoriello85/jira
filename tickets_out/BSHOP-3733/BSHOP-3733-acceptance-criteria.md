# Acceptance Criteria Generated from BSHOP-3733

## Overview
This document tracks the acceptance criteria generated from Jira ticket BSHOP-3733: "[SHOP-RELATED-**] Ajout du companyId de la marque et du MPN dans les donnees related-product".

Ticket scope:
1. Ajouter le `companyId` de la marque dans les donnees `related-product`.
2. Ajouter le champ `MPN` dans `RELATED_**.FT_Product`.
3. Permettre au front d'acceder au logo de marque sans appel supplementaire a l'API brand.
4. Permettre au front d'acceder au MPN sans appel supplementaire aux API DJUST.
5. Realiser la consolidation dans le batch `SHOP-RELATED-BATCH ProductJob`.
6. Mettre a jour les champs denormalises si la valeur source evolue.
7. Garder une consolidation stable meme quand certaines donnees source sont absentes.
8. Preserver la coherence du payload related-product lors des rejeux et des mises a jour partielles.

## Acceptance Criteria Summary

| Acceptance Criteria ID | Jira Issue | Scenario Summary | Tags | Feature File | Priority |
|------------------------|------------|------------------|------|--------------|----------|
| BSHOP-3733-1 | BSHOP-3734 | Scenario : Exposition du companyId de la marque dans l'API related-product | @critical @smoke | BSHOP-3733_critical.feature | High |
| BSHOP-3733-2 | BSHOP-3738 | Ajout automatique du champ MPN dans RELATED_**.FT_Product | @critical @smoke | BSHOP-3733_critical.feature | High |
| BSHOP-3733-3 | BSHOP-3735 | Scenario : Acces direct au logo de la marque sans appel a l'API brand | @critical | BSHOP-3733_critical.feature | High |
| BSHOP-3733-4 | BSHOP-3739 | Eviter les appels supplementaires a DJUST depuis le front pour le MPN | @critical | BSHOP-3733_critical.feature | High |
| BSHOP-3733-5 | BSHOP-3740 | Mise a jour des champs MPN et companyId si la valeur source a change | @regression | BSHOP-3733_regression.feature | Medium |
| BSHOP-3733-6 | BSHOP-4087 | Consolider le produit meme si le companyId de la marque est absent | @boundary | BSHOP-3733_boundary.feature | Medium |
| BSHOP-3733-7 | BSHOP-4088 | Consolider le produit meme si le MPN est absent dans la source DJUST | @boundary | BSHOP-3733_boundary.feature | Medium |
| BSHOP-3733-8 | BSHOP-4089 | Ne pas ecraser un champ inchange lorsqu'un seul des deux champs evolue | @regression | BSHOP-3733_regression.feature | Medium |
| BSHOP-3733-9 | BSHOP-4090 | Preserver les autres donnees related-product apres ajout du companyId et du MPN | @regression | BSHOP-3733_regression.feature | Medium |
| BSHOP-3733-10 | BSHOP-4091 | Rester idempotent quand le batch est rejoue sans changement de source | @regression | BSHOP-3733_regression.feature | Medium |
