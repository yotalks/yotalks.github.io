---
title: "Food Healthiness Is Comparative (Substitution)"
area: "Nutrition & Health"
summary: "Healthiness is always comparative and context-dependent, never an intrinsic binary label. One food is healthier than another in a given context if substituting it extends time before illness or disease—meaning the exact same food can be healthier in one setting (e.g., calories preventing starvation) and less healthy in another."
confidence: 10
definitions:
  - symbol: "H(x,y,c)"
    meaning: "food x is healthier than food y in context c"
  - symbol: "T(x,y,c)"
    meaning: "substituting x for y in context c increases expected time before illness or disease"
  - symbol: "I(x)"
    meaning: "food x has fixed context-independent healthiness regardless of what it replaces"
  - symbol: "x"
    meaning: "a food"
  - symbol: "y"
    meaning: "a comparison food"
  - symbol: "c, d"
    meaning: "dietary and physiological contexts"
premises:
  - label: "P1"
    text: "By operational definition, food x is healthier than food y in context c if and only if substituting x for y in context c increases expected time before illness or disease."
    formal: "∀x∀y∀c(H(x,y,c) ↔ T(x,y,c))"
    links:
      - title: "Healthier Foods"
        href: "/articles/healthier-foods"
      - title: "Definitions"
        href: "/articles/definitions"
  - label: "P2"
    text: "If a food x had fixed context-independent healthiness, then whether x is healthier than another food y would never flip between two contexts c and d."
    formal: "∀x(I(x) → ∀y∀c∀d(H(x,y,c) ↔ H(x,y,d)))"
  - label: "P3"
    text: "For any food x, whether substituting x for another food y delays illness depends on baseline energy and nutrient needs (e.g., calorie-dense soda delays starvation longer than leafy greens on a desert island, while the reverse holds in an energy-surplus Western diet), so there exist contexts c and d where the substitution effect flips sign."
    formal: "∀x∃y∃c∃d(T(x,y,c) ∧ ¬T(x,y,d))"
    links:
      - title: "Healthier Foods — Definition"
        href: "/articles/healthier-foods#definition"
conclusion:
  label: "C"
  text: "Therefore, no food has context-independent healthiness: evaluating any food requires specifying both the context and what food it replaces."
  formal: "∴ ∀x¬I(x)"
relatedArticles:
  - "healthier-foods"
  - "definitions"
  - "saturated-fat"
---
