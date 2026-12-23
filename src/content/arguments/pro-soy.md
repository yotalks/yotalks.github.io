---
title: "Pro Soy"
area: "Nutrition & Health"
summary: "Claims that soy lowers testosterone or raises estrogen in men are directly refuted by a 41-trial meta-analysis covering 1,753 men across doses and durations. Across human cohorts, soy intake is neutral for mortality and associated with lower prostate, lung, and gastrointestinal cancer risk."
confidence: 9
definitions:
  - symbol: "F(x)"
    meaning: "consuming x feminizes men or harms human endocrine and cancer outcomes"
  - symbol: "H(x)"
    meaning: "controlled human clinical trials show x alters testosterone or estrogen in men or clinically disrupts hormones in women"
  - symbol: "C(x)"
    meaning: "prospective human cohorts show x increases cancer risk or all-cause mortality"
  - symbol: "s"
    meaning: "soy foods and soy protein"
premises:
  - label: "P1"
    text: "Soy foods feminize men or harm human endocrine and cancer outcomes only if clinical trials show soy alters sex hormones or prospective cohorts show higher cancer or mortality risk."
    formal: "F(s) → (H(s) ∨ C(s))"
  - label: "P2"
    text: "Two clinical-trial meta-analyses—the latest pooling 41 studies and 1,753 men—find zero effect of soy protein or isoflavones on total testosterone, free testosterone, estradiol, estrone, or SHBG at any dose or duration (and no estrogen change in women)."
    formal: "¬H(s)"
    links:
      - title: "Soy — Hormones in Men"
        href: "/articles/soy#hormones-in-men"
      - title: "Soy — Hormones in Women"
        href: "/articles/soy#hormones-in-women"
  - label: "P3"
    text: "Meta-analyses of human cohorts link soy intake to lower prostate, lung, and gastrointestinal cancer risk and show no increase in all-cause, cardiovascular, or cancer mortality."
    formal: "¬C(s)"
    links:
      - title: "Soy — Cancer & Mortality"
        href: "/articles/soy#cancer"
conclusion:
  label: "C"
  text: "Therefore, soy does not feminize men or harm human hormone and cancer outcomes—it is a safe, nutrient-dense protein source."
  formal: "∴ ¬F(s)"
relatedArticles:
  - "soy"
  - "plant-vs-animal-protein"
  - "vegan-diets"
---

And regarding environmental claims blaming vegans for soy deforestation: **77% of global soy** is fed to livestock as soybean meal, while only ~7% is consumed directly as human whole soy foods (tofu, tempeh, soy milk, edamame).
