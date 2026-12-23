---
title: "Anti Processed & Red Meat"
area: "Nutrition & Health"
summary: "Prospective cohorts consistently link processed meat—and high red meat intake relative to legumes, nuts, whole grains, or poultry—to higher cardiovascular, cancer, and all-cause mortality, while replacing red meat with plant protein lowers LDL-C and mortality. Contrarian guideline critiques rely on flawed causal inferences and mismatched risk timeframes."
confidence: 7
definitions:
  - symbol: "L(x)"
    meaning: "replacing x with plant protein sources lowers circulating LDL-C and is associated with lower cardiovascular, cancer, and all-cause mortality"
  - symbol: "R(x)"
    meaning: "higher intake of x increases cardiometabolic and cancer risk relative to plant protein sources"
  - symbol: "x"
    meaning: "a dietary protein source"
  - symbol: "m"
    meaning: "processed meat and high red meat intake"
premises:
  - label: "P1"
    text: "For any dietary protein source x, if replacing x with plant protein sources lowers circulating LDL-C and is associated with lower cardiovascular, cancer, and all-cause mortality, then higher intake of x increases cardiometabolic and cancer risk relative to plant protein sources."
    formal: "∀x(L(x) → R(x))"
    links:
      - title: "The NutriRECS Guideline Breakdown"
        href: "/articles/red-meat#the-nutrirecs-guideline"
  - label: "P2"
    text: "Replacing processed meat and high red meat intake with plant protein sources lowers circulating LDL-C and is associated with lower cardiovascular, cancer, and all-cause mortality."
    formal: "L(m)"
    links:
      - title: "Red Meat — Mortality, Stroke & Trials"
        href: "/articles/red-meat"
      - title: "Saturated Fat"
        href: "/articles/saturated-fat"
conclusion:
  label: "C"
  text: "Therefore, higher intake of processed meat and red meat increases cardiometabolic and cancer risk relative to plant protein sources."
  formal: "∴ R(m)"
relatedArticles:
  - "red-meat"
  - "saturated-fat"
  - "ldl-and-heart-disease"
---

The harm signal is strongest and most consistent for **processed meat**, while evidence for unprocessed red meat is more modest and depends heavily on the replacement food.
