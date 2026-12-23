---
title: "Anti Saturated Fat"
area: "Nutrition & Health"
summary: "Controlled metabolic-ward feeding trials show saturated fat reliably raises LDL cholesterol, and converging genetic, cohort, and randomized trial evidence proves ApoB-containing lipoproteins causally drive atherosclerosis. Replacing saturated fat with polyunsaturated fat lowers both LDL and cardiovascular events."
confidence: 9
definitions:
  - symbol: "R(x)"
    meaning: "higher dietary intake of x relative to unsaturated fat reliably raises circulating LDL-C / ApoB in controlled human feeding trials"
  - symbol: "L(x)"
    meaning: "elevating LDL-C / ApoB via x causally increases atherosclerotic cardiovascular disease (ASCVD) risk, confirmed by substitution trials and genetic data"
  - symbol: "D(x)"
    meaning: "high dietary intake of x relative to unsaturated fat increases ASCVD risk"
  - symbol: "x"
    meaning: "a dietary fat class"
  - symbol: "f"
    meaning: "dietary saturated fat"
premises:
  - label: "P1"
    text: "For any dietary fat x, if higher intake of x reliably raises circulating LDL-C/ApoB in controlled feeding trials and elevating LDL-C/ApoB via x causally increases ASCVD risk, then high intake of x relative to unsaturated fat increases ASCVD risk."
    formal: "∀x((R(x) ∧ L(x)) → D(x))"
  - label: "P2"
    text: "In tightly controlled metabolic-ward and feeding trials, dietary saturated fat consistently raises LDL-C compared with polyunsaturated fat, monounsaturated fat, or complex carbohydrates."
    formal: "R(f)"
    links:
      - title: "Saturated Fat & Blood Cholesterol"
        href: "/articles/saturated-fat"
  - label: "P3"
    text: "ApoB-containing lipoproteins (primarily LDL) are a direct, cumulative cause of ASCVD, and across prospective cohorts and 2+ year randomized trials, replacing saturated fat with polyunsaturated fat lowers coronary events in proportion to the LDL reduction."
    formal: "L(f)"
    links:
      - title: "LDL and Heart Disease"
        href: "/articles/ldl-and-heart-disease"
      - title: "Replacing Saturated Fat with PUFA"
        href: "/articles/saturated-fat#replacing-saturated-fat-with-polyunsaturated-fat"
conclusion:
  label: "C"
  text: "High dietary saturated fat intake increases atherosclerotic cardiovascular disease risk relative to unsaturated fats (especially PUFAs)."
  formal: "∴ D(f)"
relatedArticles:
  - "ldl-and-heart-disease"
  - "saturated-fat"
---

## Why null meta-analyses don't overturn this

Several widely cited observational meta-analyses reported no link between saturated fat and heart disease, largely because they:
- **Adjusted for blood cholesterol** (conditioning on the causal mediator masks the effect of the exposure).
- **Ignored the replacement nutrient** (replacing saturated fat with refined starch and sugar produces little benefit compared with replacing it with unsaturated fats).
- **Compared populations above or below the steep portion of the dose–response curve.**

See the primary trial and cohort data in [Saturated Fat](/articles/saturated-fat) and the mechanistic foundation in [LDL and Heart Disease](/articles/ldl-and-heart-disease).
