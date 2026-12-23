---
title: "Anti Causal TMAO"
area: "Nutrition & Health"
summary: "Fish and seafood raise TMAO far more than meat or eggs despite fish being associated with lower cardiovascular risk, and Mendelian randomization shows genetically elevated TMAO does not cause heart disease—whereas diabetes and kidney disease causally raise TMAO."
confidence: 9
definitions:
  - symbol: "P"
    meaning: "circulating TMAO is an established causal driver of human cardiovascular disease"
  - symbol: "Q"
    meaning: "genetically elevated TMAO causally increases coronary artery disease or stroke in Mendelian randomization"
premises:
  - label: "P1"
    text: "If circulating TMAO is an established causal driver of human cardiovascular disease, then genetically elevated TMAO causally increases coronary artery disease or stroke in Mendelian randomization."
    formal: "P → Q"
    links:
      - title: "TMAO"
        href: "/articles/tmao"
  - label: "P2"
    text: "Genetically elevated TMAO does not causally increase coronary artery disease or stroke in Mendelian randomization."
    formal: "¬Q"
    links:
      - title: "Mendelian Randomization and Atherosclerosis"
        href: "/articles/mendelian-randomization-and-atherosclerosis"
      - title: "Fish and Health"
        href: "/articles/fish-and-health"
conclusion:
  label: "C"
  text: "Therefore, circulating TMAO is not an established causal driver of human cardiovascular disease."
  formal: "∴ ¬P"
relatedArticles:
  - "tmao"
  - "mendelian-randomization-and-atherosclerosis"
  - "fish-and-health"
---
