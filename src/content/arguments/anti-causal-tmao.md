---
title: "Anti-Causal TMAO"
area: "Nutrition & Health"
summary: "Fish and seafood raise TMAO far more than meat or eggs despite fish being associated with lower cardiovascular risk, and Mendelian randomization shows genetically elevated TMAO does not cause heart disease—whereas diabetes and chronic kidney disease causally raise TMAO, explaining the confounded cohort correlations."
confidence: 9
definitions:
  - symbol: "C(x)"
    meaning: "circulating metabolite x is an established causal driver of human cardiovascular disease"
  - symbol: "G(x)"
    meaning: "Mendelian randomization confirms a causal effect of genetically predicted x on coronary artery disease or stroke"
  - symbol: "F(x)"
    meaning: "foods that most strongly elevate x consistently raise cardiovascular risk in humans"
  - symbol: "t"
    meaning: "trimethylamine N-oxide (TMAO)"
premises:
  - label: "P1"
    text: "TMAO is an established causal driver of human cardiovascular disease only if genetic randomization supports causality or the foods that elevate TMAO most strongly increase human cardiovascular risk."
    formal: "C(t) → (G(t) ∨ F(t))"
    links:
      - title: "TMAO"
        href: "/articles/tmao"
  - label: "P2"
    text: "Mendelian randomization finds no causal link from genetically predicted TMAO to coronary artery disease, heart attack, stroke, or diabetes—instead, diabetes and kidney disease causally elevate TMAO."
    formal: "¬G(t)"
    links:
      - title: "Mendelian Randomization and Atherosclerosis"
        href: "/articles/mendelian-randomization-and-atherosclerosis"
  - label: "P3"
    text: "Of 46 foods tested in humans, fish and seafood raise urinary TMAO dramatically more than beef or eggs, yet seafood is associated with neutral-to-lower cardiovascular risk."
    formal: "¬F(t)"
    links:
      - title: "Fish and Health"
        href: "/articles/fish-and-health"
conclusion:
  label: "C"
  text: "Therefore, circulating TMAO is not an established causal driver of human cardiovascular disease (and observational links likely reflect reverse causation from kidney disease and metabolic dysfunction)."
  formal: "∴ ¬C(t)"
relatedArticles:
  - "tmao"
  - "mendelian-randomization-and-atherosclerosis"
  - "fish-and-health"
---
