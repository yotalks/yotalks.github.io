---
title: "Human Outcomes Beat Mechanisms"
area: "Research Methods"
summary: "Appealing to plausible biological mechanisms (in-vitro assays, rodent studies, or isolated biomarkers) cannot overturn concordant human randomized trials, prospective cohorts, and Mendelian randomization—because real human physiology contains feedback loops and thresholds that mechanistic speculation routinely misses."
confidence: 9
definitions:
  - symbol: "C(x)"
    meaning: "claim x is supported by concordant human randomized trials, prospective cohorts, and Mendelian randomization"
  - symbol: "M(x)"
    meaning: "an isolated biological mechanism (in-vitro, rodent, or biomarker assay) predicts the opposite of x"
  - symbol: "R(x)"
    meaning: "intact human physiology contains compensatory feedback loops and thresholds that routinely falsify opposing mechanistic extrapolations against x"
  - symbol: "G(x)"
    meaning: "human outcome evidence—not mechanistic speculation—should govern conclusions regarding x"
  - symbol: "x"
    meaning: "an empirical nutrition or exercise-science claim"
premises:
  - label: "P1"
    text: "For any empirical claim x, if x is supported by concordant human outcome trials, cohorts, and Mendelian randomization, and intact human physiology contains feedback loops that routinely falsify opposing mechanistic extrapolations, then human outcome evidence should govern conclusions over opposing mechanistic speculation."
    formal: "∀x((C(x) ∧ M(x) ∧ R(x)) → G(x))"
    links:
      - title: "Evidence Hierarchy"
        href: "/articles/evidence-hierarchy"
      - title: "Mendelian Randomization"
        href: "/articles/mendelian-randomization"
  - label: "P2"
    text: "Whenever an isolated in-vitro, rodent, or biomarker mechanism predicts an outcome in nutrition or exercise science, intact human physiology introduces feedback loops and thresholds that routinely cause such mechanistic extrapolations to fail when tested in humans (e.g., linoleic acid oxidation or collagen amino-acid theories)."
    formal: "∀x(M(x) → R(x))"
    links:
      - title: "Seed Oils"
        href: "/articles/seed-oils"
      - title: "Collagen Supplements"
        href: "/articles/collagen-supplements"
      - title: "Nutritional Epidemiology"
        href: "/articles/nutritional-epidemiology"
      - title: "Adjusting for Confounders"
        href: "/articles/adjusting-for-confounders"
conclusion:
  label: "C"
  text: "Whenever concordant human outcome evidence conflicts with a plausible biological mechanism, human outcome evidence should govern conclusions—with mechanisms used to explain demonstrated effects and design better trials."
  formal: "∴ ∀x((C(x) ∧ M(x)) → G(x))"
entails:
  - "seed-oils-dont-cause-chronic-disease"
  - "vaccines-outweigh-rare-side-effects"
relatedArticles:
  - "evidence-hierarchy"
  - "nutritional-epidemiology"
  - "mendelian-randomization"
  - "seed-oils"
relatedArguments:
  - "seed-oils-dont-cause-chronic-disease"
---

This principle bridges nutrition debates ([Seed Oils](/articles/seed-oils), [LDL and Heart Disease](/articles/ldl-and-heart-disease)) and exercise science ([Training Volume](/articles/training-volume), [Creatine Supplementation](/articles/creatine-supplementation)).
