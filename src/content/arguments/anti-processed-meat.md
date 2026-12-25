---
title: "Anti Processed Meat"
area: "Nutrition & Health"
summary: "Processed meat is consistently linked to higher all-cause, cardiovascular, stroke, and cancer mortality across prospective cohorts—remaining significant even after measurement-error correction—and contrarian guideline critiques rely on flawed causal inferences and mismatched risk timeframes."
confidence: 8
definitions:
  - symbol: "C(x)"
    meaning: "prospective cohorts consistently link x to higher all-cause, cardiovascular, stroke, and cancer mortality even after measurement-error correction"
  - symbol: "R(x)"
    meaning: "higher intake of x increases cardiometabolic, cancer, and all-cause mortality risk"
  - symbol: "x"
    meaning: "a dietary meat category"
  - symbol: "p"
    meaning: "processed meat"
premises:
  - label: "P1"
    text: "For any dietary meat category x, if prospective cohorts consistently link x to higher all-cause, cardiovascular, stroke, and cancer mortality even after measurement-error correction, then higher intake of x increases cardiometabolic, cancer, and all-cause mortality risk."
    formal: "∀x(C(x) → R(x))"
    links:
      - title: "The NutriRECS Guideline Breakdown"
        href: "/articles/red-meat#the-nutrirecs-guideline"
      - title: "Pro Nutritional Epidemiology"
        href: "/arguments/pro-nutritional-epidemiology"
  - label: "P2"
    text: "Prospective cohorts consistently link processed meat to higher all-cause, cardiovascular, stroke, and cancer mortality even after measurement-error correction."
    formal: "C(p)"
    links:
      - title: "Red Meat — All-Cause Mortality"
        href: "/articles/red-meat#all-cause-mortality"
      - title: "Red Meat — Stroke"
        href: "/articles/red-meat#stroke"
conclusion:
  label: "C"
  text: "Therefore, higher intake of processed meat increases cardiometabolic, cancer, and all-cause mortality risk."
  formal: "∴ R(p)"
relatedArticles:
  - "red-meat"
  - "saturated-fat"
  - "ldl-and-heart-disease"
relatedArguments:
  - "anti-red-meat"
  - "saturated-fat-causes-heart-disease"
---
