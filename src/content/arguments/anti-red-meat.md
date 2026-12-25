---
title: "Anti Red Meat"
area: "Nutrition & Health"
summary: "Standalone mortality evidence for unprocessed red meat is weaker and less consistent than for processed meat, but the comparison food matters: replacing red meat with legumes, soy, nuts, or whole grains lowers LDL-C in randomized trials and lowers stroke, cancer, and mortality risk in substitution analyses."
confidence: 6
definitions:
  - symbol: "L(x)"
    meaning: "replacing x with legumes, soy, nuts, or whole grains lowers circulating LDL-C and is associated with lower stroke, cancer, and all-cause mortality"
  - symbol: "R(x)"
    meaning: "higher intake of x increases cardiometabolic and mortality risk relative to plant protein sources"
  - symbol: "x"
    meaning: "a dietary protein source"
  - symbol: "r"
    meaning: "unprocessed red meat"
premises:
  - label: "P1"
    text: "For any dietary protein source x, if replacing x with legumes, soy, nuts, or whole grains lowers circulating LDL-C and is associated with lower stroke, cancer, and all-cause mortality, then higher intake of x increases cardiometabolic and mortality risk relative to plant protein sources."
    formal: "∀x(L(x) → R(x))"
    links:
      - title: "Atherogenic ApoB"
        href: "/arguments/atherogenic-apob"
      - title: "Comparative Food Healthiness"
        href: "/arguments/healthy-food-substitution"
  - label: "P2"
    text: "Replacing unprocessed red meat with legumes, soy, nuts, or whole grains lowers circulating LDL-C and is associated with lower stroke, cancer, and all-cause mortality."
    formal: "L(r)"
    links:
      - title: "Red Meat — Trials"
        href: "/articles/red-meat#trials"
      - title: "Red Meat — All-Cause Mortality & Stroke"
        href: "/articles/red-meat#all-cause-mortality"
conclusion:
  label: "C"
  text: "Therefore, higher intake of unprocessed red meat increases cardiometabolic and mortality risk relative to plant protein sources."
  formal: "∴ R(r)"
relatedArticles:
  - "red-meat"
  - "saturated-fat"
  - "ldl-and-heart-disease"
relatedArguments:
  - "anti-processed-meat"
  - "saturated-fat-causes-heart-disease"
---
