---
title: "Dairy Fat Raises LDL & Links to Prostate Risk"
area: "Nutrition & Health"
summary: "Null cohort associations for full-fat dairy fail to control what dairy replaces; when background diet is held constant in crossover trials, whole milk raises LDL and ApoB compared with skim milk and vegetable-oil cheese lowers LDL. Across prospective cohort meta-analyses, total dairy is also linked to slightly higher prostate cancer risk, while dairy looks mildly anti-inflammatory in trials."
confidence: 7
definitions:
  - symbol: "H(x)"
    meaning: "full-fat x is shown to be LDL-neutral when substituting against the same background diet"
  - symbol: "T(x)"
    meaning: "controlled substitution trials holding background diet constant show full-fat x does not raise LDL/ApoB relative to low-fat or unsaturated alternatives"
  - symbol: "C(x)"
    meaning: "uncontrolled cohort studies that don't specify the replacement food can overturn controlled feeding trials for x"
  - symbol: "d"
    meaning: "full-fat dairy"
premises:
  - label: "P1"
    text: "Full-fat dairy is shown to be LDL-neutral only if controlled substitution trials show no LDL/ApoB rise or uncontrolled cohorts can overturn controlled feeding trials."
    formal: "H(d) → (T(d) ∨ C(d))"
    links:
      - title: "Dairy Fat and Heart Disease"
        href: "/articles/dairy#dairy-fat-and-heart-disease"
  - label: "P2"
    text: "In controlled crossover trials holding the rest of the diet constant, whole milk raises LDL-C and ApoB compared with skim milk, and PUFA-enriched cheese lowers LDL-C compared with milk-fat cheese."
    formal: "¬T(d)"
    links:
      - title: "Two Controlled Comparisons & Cheese"
        href: "/articles/dairy#two-controlled-comparisons"
  - label: "P3"
    text: "Cohort studies that do not control what dairy replaces cannot overturn controlled substitution trials and the established saturated-fat → LDL/ApoB causal chain."
    formal: "¬C(d)"
    links:
      - title: "Anti Saturated Fat"
        href: "/arguments/saturated-fat-causes-heart-disease"
conclusion:
  label: "C"
  text: "Therefore, full-fat dairy is not shown to be LDL-neutral—its saturated fat raises LDL/ApoB when properly isolated, alongside a modest cohort link between total dairy and prostate cancer risk."
  formal: "∴ ¬H(d)"
relatedArticles:
  - "dairy"
  - "saturated-fat"
  - "ldl-and-heart-disease"
---
