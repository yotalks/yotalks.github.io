---
title: "Healthy Fish (Low-Contaminant)"
area: "Nutrition & Health"
summary: "Modern cohorts from the 2000s onward consistently link fish intake to lower all-cause and colorectal cancer mortality—matching falling mercury and dioxin contamination over the same period—meaning low-contaminant fish is health-promoting (even though its edge over vegan diets isn't explained by B12, vitamin D, or standard omega-3 supplements)."
confidence: 8
definitions:
  - symbol: "B(x)"
    meaning: "modern prospective cohorts (after declining contaminant levels) consistently associate x with lower mortality and colorectal cancer risk"
  - symbol: "T(x)"
    meaning: "historical mixed/null cohort results for x are coherently explained by higher past mercury and dioxin contamination"
  - symbol: "H(x)"
    meaning: "low-contaminant x is health-promoting in human dietary patterns"
  - symbol: "x"
    meaning: "a whole food group"
  - symbol: "f"
    meaning: "low-contaminant fish"
premises:
  - label: "P1"
    text: "For any whole food group x, if modern cohorts after declining contamination consistently associate x with lower mortality and cancer risk and earlier mixed findings align with higher contaminant burdens, then low-contaminant x is health-promoting."
    formal: "∀x((B(x) ∧ T(x)) → H(x))"
  - label: "P2"
    text: "In modern cohorts (such as Adventist Health Study 2), pesco-vegetarians had the lowest all-cause mortality (HR 0.81) and 43% lower colorectal cancer risk."
    formal: "B(f)"
    links:
      - title: "Fish and Health"
        href: "/articles/fish-and-health"
      - title: "Vegetarian Diets and Mortality"
        href: "/articles/vegetarian-diets-and-mortality"
  - label: "P3"
    text: "Older 1990s cohorts showed mixed or null fish results while mercury, dioxins, and dioxin-like PCBs in fish subsequently declined substantially over the 2000s."
    formal: "T(f)"
    links:
      - title: "Contaminants and Changing Results"
        href: "/articles/fish-and-health#contaminants-and-changing-results"
conclusion:
  label: "C"
  text: "Therefore, low-contaminant fish is health-promoting (though heavily contaminated fish can offset those benefits, and animal-ethics considerations remain separate)."
  formal: "∴ H(f)"
relatedArticles:
  - "fish-and-health"
  - "omega-3-supplementation"
  - "vegetarian-diets-and-mortality"
---
