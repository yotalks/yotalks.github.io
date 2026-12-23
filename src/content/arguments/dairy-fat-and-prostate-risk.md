---
title: "Anti Dairy Fat"
area: "Nutrition & Health"
summary: "Null cohort associations for full-fat dairy fail to control what dairy replaces. When background diet is held constant in crossover trials, whole milk raises LDL and ApoB compared with skim milk and vegetable-oil cheese lowers LDL compared with milk-fat cheese."
confidence: 7
definitions:
  - symbol: "R(x)"
    meaning: "x raises circulating LDL-C and ApoB when background diet is held constant against low-fat or unsaturated alternatives"
  - symbol: "N(x)"
    meaning: "x is LDL-neutral"
  - symbol: "x"
    meaning: "a dietary fat source"
  - symbol: "d"
    meaning: "full-fat dairy"
premises:
  - label: "P1"
    text: "For any dietary fat source x, if x raises circulating LDL-C and ApoB when background diet is held constant against low-fat or unsaturated alternatives, then x is not LDL-neutral."
    formal: "∀x(R(x) → ¬N(x))"
    links:
      - title: "Anti Saturated Fat"
        href: "/arguments/saturated-fat-causes-heart-disease"
  - label: "P2"
    text: "Full-fat dairy raises circulating LDL-C and ApoB when background diet is held constant against low-fat or unsaturated alternatives."
    formal: "R(d)"
    links:
      - title: "Two Controlled Comparisons & Cheese"
        href: "/articles/dairy#two-controlled-comparisons"
      - title: "Dairy Fat and Heart Disease"
        href: "/articles/dairy#dairy-fat-and-heart-disease"
conclusion:
  label: "C"
  text: "Therefore, full-fat dairy is not LDL-neutral."
  formal: "∴ ¬N(d)"
relatedArticles:
  - "dairy"
  - "saturated-fat"
  - "ldl-and-heart-disease"
---
