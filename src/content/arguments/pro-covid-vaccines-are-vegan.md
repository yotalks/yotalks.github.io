---
title: "COVID Vaccines Are Compatible With Veganism"
area: "Ethics & Society"
summary: "mRNA COVID-19 vaccines contain no animal ingredients in the final product (with Moderna being cell-free and plant-derived cholesterol), and even under a conservative steelman of regulatory animal testing (~106 animals ≈ 3.12 human cortical-neuron equivalents), the estimated human lives saved exceed testing costs by tens of thousands to one—justifying vaccination under utilitarian or threshold-deontological veganism."
confidence: 7
definitions:
  - symbol: "A(x)"
    meaning: "medical intervention x relies on avoidable animal ingredients in its final product for a trivial purpose"
  - symbol: "B(x)"
    meaning: "the expected sentient lives saved by x vastly outweigh unavoidable regulatory animal-testing costs even under sentience weighting"
  - symbol: "C(x)"
    meaning: "x is ethically compatible with utilitarian or threshold-deontological veganism"
  - symbol: "x"
    meaning: "a life-saving medical intervention"
  - symbol: "m"
    meaning: "mRNA COVID-19 vaccination"
premises:
  - label: "P1"
    text: "For any life-saving medical intervention x, if x avoids unnecessary animal ingredients in its final product and its expected sentient lives saved vastly outweigh unavoidable regulatory animal-testing costs, then x is compatible with utilitarian or threshold-deontological veganism."
    formal: "∀x((¬A(x) ∧ B(x)) → C(x))"
    links:
      - title: "COVID Vax Being Vegan"
        href: "/articles/covid-vax-being-vegan"
  - label: "P2"
    text: "mRNA COVID-19 vaccines contain no animal ingredients in the final vaccine product."
    formal: "¬A(m)"
    links:
      - title: "Ingredients and Manufacturing"
        href: "/articles/covid-vax-being-vegan#ingredients-and-manufacturing"
  - label: "P3"
    text: "Even under conservative sentience-weighted estimates of regulatory animal testing, the expected human lives saved by mRNA COVID-19 vaccination vastly outweigh those testing costs."
    formal: "B(m)"
    links:
      - title: "Sentience-Weighted Comparison"
        href: "/articles/covid-vax-being-vegan#sentience-weighted-comparison"
conclusion:
  label: "C"
  text: "Therefore, mRNA COVID-19 vaccination is compatible with utilitarian and threshold-deontological veganism."
  formal: "∴ C(m)"
relatedArticles:
  - "covid-vax-being-vegan"
  - "vaccine-safety"
  - "animal-rights"
relatedArguments:
  - "vaccines-outweigh-rare-side-effects"
  - "name-the-trait"
---

See the complete step-by-step cortical-neuron and lives-saved math in [COVID Vax Being Vegan](/articles/covid-vax-being-vegan).
