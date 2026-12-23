---
title: "Anti Processed & Red Meat"
area: "Nutrition & Health"
summary: "Large cohorts consistently link processed meat—and high red meat intake relative to legumes, nuts, whole grains, or poultry—to higher cardiovascular, cancer, and all-cause mortality, while replacing red meat with plant protein lowers LDL-C and mortality. The 2019 NutriRECS 'carry on' guideline relies on a flawed causal inference and mismatched risk timeframes."
confidence: 7
definitions:
  - symbol: "C(x)"
    meaning: "human outcome studies and controlled substitution analyses consistently link x (relative to plant proteins) to higher LDL-C, CVD, stroke, cancer, and mortality"
  - symbol: "N(x)"
    meaning: "contrarian guideline critiques validly overturn the causal evidence linking x to chronic disease"
  - symbol: "R(x)"
    meaning: "higher intake of x increases cardiometabolic and cancer risk relative to plant-protein alternatives"
  - symbol: "x"
    meaning: "a dietary meat category"
  - symbol: "m"
    meaning: "processed meat and high red meat intake"
premises:
  - label: "P1"
    text: "For any meat category x, if human outcome studies and controlled substitution analyses consistently link x to higher LDL-C, CVD, stroke, cancer, and mortality—and contrarian guideline critiques do not validly overturn that evidence—then higher intake of x increases cardiometabolic and cancer risk relative to plant-protein alternatives."
    formal: "∀x((C(x) ∧ ¬N(x)) → R(x))"
  - label: "P2"
    text: "Processed meat and high red meat intake are consistently linked to higher mortality, stroke, and cancer, while replacing red meat with legumes, soy, or nuts lowers LDL-C and mortality."
    formal: "C(m)"
    links:
      - title: "Red Meat — Mortality, Stroke & Trials"
        href: "/articles/red-meat"
      - title: "Saturated Fat"
        href: "/articles/saturated-fat"
  - label: "P3"
    text: "Contrarian guideline critiques fail to overturn this evidence because they rely on mismatched risk timeframes, flawed single-food causal tests, and double-penalizing observational evidence."
    formal: "¬N(m)"
    links:
      - title: "The NutriRECS Guideline Breakdown"
        href: "/articles/red-meat#the-nutrirecs-guideline"
conclusion:
  label: "C"
  text: "Therefore, higher intake of processed meat (and red meat relative to plant protein sources) increases cardiometabolic and cancer risk."
  formal: "∴ R(m)"
relatedArticles:
  - "red-meat"
  - "saturated-fat"
  - "ldl-and-heart-disease"
---

Note the distinction in strength of evidence: the harm signal is strongest and most consistent for **processed meat** (even after measurement-error correction in EPIC), while evidence for unprocessed red meat is somewhat more modest and depends heavily on the replacement food.
