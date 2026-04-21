# Sub-Tasks Generated from FS-2447

## Overview
This document tracks the test scenarios generated from Jira ticket FS-2447: "Guide d'achat historique : migration Wordpress vers Salon".

Ticket scope:
1. Keep the historical migration gated until the project receives explicit approval
2. Preserve the validated rule that Salon no longer links to historical buying guides
3. Capture the open decision between redirect-only and full migration
4. Treat SEO risk and data-migration scope as unresolved validation points

---

## Sub-Tasks Summary

| Sub-Task ID | Scenario Summary | Tags | Feature File | Priority |
|-------------|------------------|------|--------------|----------|
| FS-2447-1 | Keep historical buying guides out of Salon internal linking while migration is pending | @critical @smoke | FS-2447_critical.feature | High |
| FS-2447-2 | Assess SEO acceptance before historical guides become orphan URLs | @boundary | FS-2447_boundary.feature | Medium |
| FS-2447-3 | Preserve WordPress as the source of truth when redirect-only strategy is selected | @boundary | FS-2447_boundary.feature | Medium |
| FS-2447-4 | Migrate historical guide data into Salon only if the full migration strategy is approved | @boundary | FS-2447_boundary.feature | Medium |
| FS-2447-5 | Keep the implementation path stable until one migration strategy is formally selected | @regression | FS-2447_regression.feature | Medium |
