# Sub-Tasks Generated from FS-2470

## Overview
This document tracks the test scenarios generated from Jira ticket FS-2470: ""Guide d'achat IA - SEO - Sitemaps - à livrer apres MEP sauf si on est en avance"".

Ticket scope:
1. Create one XML sitemap file per language containing all GA indexable URLs for buying guides.
2. Validate integration of language-specific sitemaps into the main 3W sitemap.
3. Ensure sitemaps include only active buying guides and handle edge cases gracefully.

---

## Sub-Tasks Summary

| Sub-Task ID | Jira Key | Scenario Summary | Tags | Feature File | Priority |
|-------------|----------|------------------|------|--------------|----------|
| FS-2470-1 | FS-2516 | Generate XML sitemap for each supported language with buying guide URLs | @critical @smoke | FS-2470_critical.feature | High |
| FS-2470-2 | FS-2517 | Include all active buying guides in the appropriate language sitemaps | @critical | FS-2470_critical.feature | High |
| FS-2470-3 | FS-2518 | Ensure generated sitemaps are valid XML format | @critical | FS-2470_critical.feature | High |
| FS-2470-4 | FS-2519 | Integrate language-specific sitemaps into the main 3W sitemap | @critical @smoke | FS-2470_critical.feature | High |
| FS-2470-5 | FS-2520 | Exclude inactive or draft buying guides from sitemaps | @boundary | FS-2470_boundary.feature | Medium |
| FS-2470-6 | FS-2521 | Handle languages with no active buying guides gracefully | @boundary | FS-2470_boundary.feature | Medium |
| FS-2470-7 | FS-2522 | Properly encode special characters in buying guide URLs | @boundary | FS-2470_boundary.feature | Medium |
| FS-2470-8 | FS-2523 | Verify sitemap generation does not break existing SEO functionality | @regression | FS-2470_regression.feature | Medium |

---

## Tag Breakdown

### @critical (4 scenarios)
High-priority scenarios validating the core sitemap generation and integration:
- FS-2470-1: Generate sitemaps per language with buying guide URLs
- FS-2470-2: Include all active guides in sitemaps
- FS-2470-3: Ensure XML validity of generated sitemaps
- FS-2470-4: Integrate sitemaps into main 3W sitemap

### @boundary (3 scenarios)
Scenarios testing edge cases and error handling:
- FS-2470-5: Exclude inactive guides from sitemaps
- FS-2470-6: Handle empty language sitemaps
- FS-2470-7: Encode special characters in URLs

### @smoke (2 scenarios)
Fast confidence checks for main sitemap functionality:
- FS-2470-1: Basic sitemap generation per language
- FS-2470-4: Sitemap integration into main site

### @regression (1 scenario)
Ensure no regression in existing SEO features:
- FS-2470-8: Sitemap generation doesn't break existing SEO
