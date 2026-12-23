---
title: "Pro Daily Sunscreen"
area: "Nutrition & Health"
summary: "In the Nambour randomized controlled trial, daily broad-spectrum sunscreen cut squamous cell carcinoma tumors by 39%, reduced invasive melanoma by 73%, and slowed visible skin aging by 24%—with zero increase in all-cause mortality across 21 years of follow-up."
confidence: 8
definitions:
  - symbol: "E(x)"
    meaning: "daily use of x substantially reduces skin cancer and visible photoaging"
  - symbol: "M(x)"
    meaning: "daily use of x increases all-cause, cardiovascular, or cancer mortality"
  - symbol: "H(x)"
    meaning: "daily use of x is a high-yield preventive skin-health intervention"
  - symbol: "x"
    meaning: "a topical dermatological intervention"
  - symbol: "s"
    meaning: "daily broad-spectrum sunscreen (SPF 30+)"
premises:
  - label: "P1"
    text: "For any topical intervention x, if daily use of x substantially reduces skin cancer and visible photoaging without increasing all-cause, cardiovascular, or cancer mortality, then daily use of x is a high-yield preventive skin-health intervention."
    formal: "∀x((E(x) ∧ ¬M(x)) → H(x))"
  - label: "P2"
    text: "Daily broad-spectrum sunscreen substantially reduces skin cancer and visible photoaging."
    formal: "E(s)"
    links:
      - title: "Sun Exposure and Sunscreen — RCTs"
        href: "/articles/sun-exposure-and-sunscreen#randomized-trial-evidence"
  - label: "P3"
    text: "Daily broad-spectrum sunscreen does not increase all-cause, cardiovascular, or cancer mortality."
    formal: "¬M(s)"
    links:
      - title: "Sunlight and Mortality"
        href: "/articles/sun-exposure-and-sunscreen#sunlight-and-mortality"
conclusion:
  label: "C"
  text: "Therefore, daily broad-spectrum sunscreen (SPF 30+) is one of the highest-yield, evidence-backed preventive skin-health interventions."
  formal: "∴ H(s)"
relatedArticles:
  - "sun-exposure-and-sunscreen"
  - "collagen-supplements"
---

Observational studies claiming sun-avoiders die earlier are heavily confounded by baseline health and activity; the 21-year **randomized** follow-up directly tests sunscreen assignment without that confound, and vitamin D can be supplemented cleanly.
