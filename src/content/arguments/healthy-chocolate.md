---
title: "Pro Dark Chocolate (LDL-Neutral to Lowering)"
area: "Nutrition & Health"
summary: "Despite containing saturated fat, dark chocolate does not raise LDL cholesterol and modestly lowers it in human trials: cocoa solids supply LDL-lowering polyphenols and fiber, while cocoa butter's primary saturated fat—stearic acid—largely converts to LDL-lowering monounsaturated fats."
confidence: 7
definitions:
  - symbol: "R(x)"
    meaning: "consuming x raises circulating LDL-C in controlled human feeding trials"
  - symbol: "F(x)"
    meaning: "the primary saturated fatty acid in x elevates LDL-C in controlled human trials"
  - symbol: "N(x)"
    meaning: "the food matrix of x lacks counteracting LDL-lowering compounds (polyphenols and fiber)"
  - symbol: "c"
    meaning: "dark chocolate / cocoa"
premises:
  - label: "P1"
    text: "Dark chocolate raises circulating LDL-C in human trials only if its primary saturated fatty acid elevates LDL-C or its cocoa matrix lacks counteracting LDL-lowering components."
    formal: "R(c) → (F(c) ∨ N(c))"
    links:
      - title: "Chocolate"
        href: "/articles/chocolate"
  - label: "P2"
    text: "Cocoa butter's main saturated fat is stearic acid, which does not raise LDL-C in controlled feeding studies (WHO/Mensink 2016) and largely converts into oleic and palmitoleic monounsaturated fats."
    formal: "¬F(c)"
    links:
      - title: "Cocoa Butter and Stearic Acid"
        href: "/articles/chocolate#cocoa-butter-and-stearic-acid"
  - label: "P3"
    text: "Cocoa solids contain flavanols/polyphenols and fiber that lower LDL-C (~7% vs. white chocolate) and improve blood pressure in randomized human trials."
    formal: "¬N(c)"
    links:
      - title: "Cocoa Solids"
        href: "/articles/chocolate#cocoa-solids"
conclusion:
  label: "C"
  text: "Therefore, dark chocolate does not raise LDL cholesterol despite its saturated fat content and is LDL-neutral to modestly LDL-lowering."
  formal: "∴ ¬R(c)"
relatedArticles:
  - "chocolate"
  - "saturated-fat"
  - "ldl-and-heart-disease"
---
