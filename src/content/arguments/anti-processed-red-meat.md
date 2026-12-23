---
title: "Anti Processed & Red Meat"
area: "Nutrition & Health"
summary: "Large cohorts consistently link processed meat—and high red meat intake relative to legumes, nuts, whole grains, or poultry—to higher cardiovascular, cancer, and all-cause mortality, while replacing red meat with plant protein lowers LDL-C and mortality. The 2019 NutriRECS 'carry on' guideline relies on a flawed causal inference and mismatched risk timeframes."
confidence: 8
definitions:
  - symbol: "C(x)"
    meaning: "large prospective cohorts and substitution analyses consistently link x (relative to plant proteins/whole grains) to higher mortality, CVD, stroke, and cancer"
  - symbol: "N(x)"
    meaning: "the 2019 NutriRECS guideline validly overturns the causal evidence linking x to chronic disease"
  - symbol: "R(x)"
    meaning: "higher intake of x increases cardiometabolic and cancer risk relative to plant-protein alternatives"
  - symbol: "x"
    meaning: "a dietary meat category"
  - symbol: "m"
    meaning: "processed meat and high red meat intake"
premises:
  - label: "P1"
    text: "For any meat category x, if large prospective cohorts and controlled substitution trials consistently link x to higher LDL, CVD, stroke, cancer, and mortality—and the 2019 NutriRECS guideline does not validly overturn that evidence—then higher intake of x increases cardiometabolic and cancer risk relative to plant-protein alternatives."
    formal: "∀x((C(x) ∧ ¬N(x)) → R(x))"
  - label: "P2"
    text: "Large US and European cohorts link processed meat—and high red meat intake—to higher mortality, stroke, and cancer, while replacing red meat with legumes, soy, or nuts lowers LDL-C in RCTs and mortality in substitution analyses."
    formal: "C(m)"
    links:
      - title: "Red Meat — Mortality, Stroke & Trials"
        href: "/articles/red-meat"
      - title: "Saturated Fat"
        href: "/articles/saturated-fat"
  - label: "P3"
    text: "The 2019 NutriRECS guideline fails to overturn this evidence: it used a flawed single-food-vs-dietary-pattern causal test, put cancer on a lifetime risk clock vs. cardiovascular disease on a 10-year clock, and double-penalized observational studies for residual confounding."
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
