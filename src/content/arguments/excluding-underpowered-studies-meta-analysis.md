---
title: "Exclude Underpowered Studies When Powered Trials Exist"
area: "Research Methods"
summary: "More studies do not always produce a better meta-analysis. Low statistical power inflates effect sizes and reduces replicability; across 14,886 Cochrane meta-analyses, underpowered trials overstated effects by 12–15%, so when enough adequately powered trials exist, excluding underpowered ones improves causal estimates at a modest precision cost."
confidence: 8
definitions:
  - symbol: "P"
    meaning: "underpowered studies provide weaker, more inflated causal estimates than adequately powered studies"
  - symbol: "Q"
    meaning: "when sufficient adequately powered studies exist, meta-analytic summations excluding underpowered studies provide better causal estimates than summations pooling both adequately powered and underpowered studies"
premises:
  - label: "P1"
    text: "If underpowered studies provide weaker, more inflated causal estimates than adequately powered studies, then when sufficient adequately powered studies exist, meta-analyses excluding underpowered studies provide better causal estimates than meta-analyses pooling both together."
    formal: "P → Q"
    links:
      - title: "Underpowered studies in meta-analysis"
        href: "/articles/underpowered-studies-in-meta-analysis"
  - label: "P2"
    text: "Low statistical power makes statistically significant findings less likely to reflect true effects and systematically inflates effect sizes (Button 2013); across 14,886 Cochrane meta-analyses (Turner 2013), underpowered trials showed 12–15% larger effects than adequately powered trials, and excluding them reduced heterogeneity while raising pooled standard error by only a median of 11%."
    formal: "P"
    links:
      - title: "Button 2013 (Power failure)"
        href: "https://pubmed.ncbi.nlm.nih.gov/23571845/"
      - title: "Turner 2013 (14,886 Cochrane meta-analyses)"
        href: "https://pmc.ncbi.nlm.nih.gov/articles/PMC3609745/"
      - title: "Sample size and power"
        href: "/articles/sample-size-and-power"
conclusion:
  label: "C"
  text: "Therefore, when sufficient adequately powered studies exist, excluding underpowered studies yields better meta-analytic causal estimates than pooling adequately powered and underpowered studies together."
  formal: "∴ Q"
relatedArticles:
  - "underpowered-studies-in-meta-analysis"
  - "sample-size-and-power"
  - "evidence-hierarchy"
---
