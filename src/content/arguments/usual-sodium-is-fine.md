---
title: "Usual Sodium Intake Is Fine for Healthy Adults"
area: "Nutrition & Health"
summary: "For healthy individuals without pre-existing conditions like hypertension, heart disease, diabetes, cirrhosis, or kidney failure, usual sodium intake (~2.6–4.9 g/day) sits at the lowest-mortality trough of a U-shaped curve—so strict sodium restriction is unnecessary for healthy people."
confidence: 7
definitions:
  - symbol: "R(x)"
    meaning: "strictly restricting daily sodium below usual intakes is warranted for population x"
  - symbol: "P(x)"
    meaning: "population x has pre-existing sodium-sensitive comorbidities (e.g., hypertension, CHD, kidney disease, cirrhosis)"
  - symbol: "L(x)"
    meaning: "lowering sodium below usual intakes (~2.6–4.9 g/day) reduces all-cause mortality in population x"
  - symbol: "h"
    meaning: "healthy adults without pre-existing cardiometabolic, hepatic, or renal comorbidities"
premises:
  - label: "P1"
    text: "Strict sodium restriction below usual intakes is warranted for healthy adults only if they have pre-existing sodium-sensitive comorbidities or lowering sodium below usual intakes reduces mortality in healthy adults."
    formal: "R(h) → (P(h) ∨ L(h))"
    links:
      - title: "Sodium"
        href: "/articles/sodium"
  - label: "P2"
    text: "By definition, healthy adults without cardiometabolic, hepatic, or renal disease do not have those pre-existing comorbidities."
    formal: "¬P(h)"
  - label: "P3"
    text: "Meta-analyses of sodium and mortality show a U-shaped relationship where usual intakes (~2.6–4.9 g sodium / 6.6–12.3 g NaCl) are associated with lower mortality than either very low or very high intakes."
    formal: "¬L(h)"
    links:
      - title: "Sodium"
        href: "/articles/sodium"
conclusion:
  label: "C"
  text: "Therefore, healthy adults without sodium-sensitive comorbidities do not need to strictly restrict usual daily sodium intake."
  formal: "∴ ¬R(h)"
relatedArticles:
  - "sodium"
  - "nutritional-epidemiology"
---
