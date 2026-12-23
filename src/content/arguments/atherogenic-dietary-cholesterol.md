---
title: "Atherogenic Dietary Cholesterol"
area: "Nutrition & Health"
summary: "Dietary cholesterol raises blood LDL-C along a hyperbolic curve that flattens at high typical intakes (~300 to 500 mg/day), which is why average-intake cohorts struggle to see it—yet moving from 0 to 300 mg/day raises LDL-C by ~10 mg/dL, and because LDL causally drives heart disease, dietary cholesterol increases risk."
confidence: 9
definitions:
  - symbol: "R(x)"
    meaning: "exposure x durably raises circulating LDL-C / ApoB in controlled human feeding trials (accounting for baseline intake)"
  - symbol: "L(x)"
    meaning: "any exposure that durably raises LDL-C / ApoB increases atherosclerotic cardiovascular disease risk proportionally"
  - symbol: "D(x)"
    meaning: "exposure x increases atherosclerotic cardiovascular disease risk"
  - symbol: "x"
    meaning: "a dietary exposure"
  - symbol: "c"
    meaning: "dietary cholesterol"
premises:
  - label: "P1"
    text: "For any dietary exposure x, if x durably raises circulating LDL-C/ApoB in controlled feeding trials and exposures that durably raise LDL-C/ApoB increase ASCVD risk proportionally, then x increases ASCVD risk."
    formal: "∀x((R(x) ∧ L(x)) → D(x))"
    links:
      - title: "Atherogenic ApoB"
        href: "/arguments/atherogenic-apob"
  - label: "P2"
    text: "Across 55 randomized feeding trials (2,652 subjects), dietary cholesterol raises LDL-C along a flattening hyperbolic curve—adding ~10 mg/dL from 0 to 300 mg/day even though changes above 300 mg/day are small."
    formal: "R(c)"
    links:
      - title: "Dietary Cholesterol Dose Response"
        href: "/articles/dietary-cholesterol#a-dose-response-that-flattens-out"
  - label: "P3"
    text: "LDL/ApoB causally increases heart disease risk linearly across all risk levels, and concurrent HDL rises do not cancel LDL-mediated risk."
    formal: "L(c)"
    links:
      - title: "LDL and Heart Disease"
        href: "/articles/ldl-and-heart-disease"
      - title: "Why It Still Raises Heart Disease Risk"
        href: "/articles/dietary-cholesterol#why-it-still-raises-heart-disease-risk"
conclusion:
  label: "C"
  text: "Therefore, dietary cholesterol increases atherosclerotic cardiovascular disease risk (most meaningfully between 0 and ~300 mg/day)."
  formal: "∴ D(c)"
buildsOn:
  - "atherogenic-apob"
relatedArticles:
  - "dietary-cholesterol"
  - "ldl-and-heart-disease"
---
