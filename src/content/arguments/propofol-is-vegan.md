---
title: "Propofol Is Vegan"
area: "Ethics & Society"
summary: "Propofol contains egg lecithin, but a typical surgical or sedation procedure uses less than a single egg's worth and sends negligible financial demand to animal agriculture. When no medically suitable alternative exists, the benefit of a medically necessary procedure vastly outweighs that tiny cost."
confidence: 8
definitions:
  - symbol: "C(x)"
    meaning: "accepting medical agent x when no medically suitable alternative exists is compatible with utilitarian and threshold-deontological veganism"
  - symbol: "N(x)"
    meaning: "x is needed for a medically necessary procedure where animal-free alternatives are suboptimal or contraindicated"
  - symbol: "O(x)"
    meaning: "the clinical benefit of x vastly outweighs the negligible financial demand sent to animal agriculture by its trace animal-derived excipient"
  - symbol: "x"
    meaning: "a medical agent containing a trace animal-derived excipient"
  - symbol: "p"
    meaning: "propofol emulsion"
premises:
  - label: "P1"
    text: "For any medical agent x, if x is needed for a medically necessary procedure without a suitable alternative and its medical benefit vastly outweighs the negligible demand sent to animal agriculture, then using x is compatible with utilitarian and threshold-deontological veganism."
    formal: "∀x((N(x) ∧ O(x)) → C(x))"
    links:
      - title: "Propofol — Ethics"
        href: "/articles/propofol#ethics"
      - title: "COVID Vaccines Are Vegan"
        href: "/arguments/pro-covid-vaccines-are-vegan"
  - label: "P2"
    text: "In medically necessary procedures where alternative anesthetics are suboptimal or contraindicated, propofol has no medically suitable animal-free substitute."
    formal: "N(p)"
    links:
      - title: "What Propofol Is"
        href: "/articles/propofol#what-propofol-is"
  - label: "P3"
    text: "A typical propofol procedure uses only a small fraction of a single egg's worth of lecithin, sending negligible financial demand to animal agriculture relative to the benefit of safe medical anesthesia."
    formal: "O(p)"
    links:
      - title: "Cost to Animal Agriculture"
        href: "/articles/propofol#cost-to-animal-agriculture"
conclusion:
  label: "C"
  text: "Therefore, accepting propofol for a medically necessary procedure when no medically suitable alternative exists is compatible with veganism."
  formal: "∴ C(p)"
relatedArticles:
  - "propofol"
  - "covid-vax-being-vegan"
  - "metaethics"
relatedArguments:
  - "pro-covid-vaccines-are-vegan"
  - "name-the-trait"
---
