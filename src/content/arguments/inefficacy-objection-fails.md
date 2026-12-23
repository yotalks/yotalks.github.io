---
title: "Anti Inefficacy Objection"
area: "Ethics & Society"
summary: "Claiming that one individual going vegan makes no difference to factory farming ignores expected value: supply chains adjust in discrete thresholds, so each purchase carries a small probability of triggering a large drop in animals bred—yielding roughly the same expected impact per meal as a continuous market."
confidence: 9
definitions:
  - symbol: "E(x)"
    meaning: "the causal inefficacy objection morally excuses purchasing x"
  - symbol: "Z(x)"
    meaning: "purchasing x has zero or negligible expected impact on the number of sentient animals harmed"
  - symbol: "T(x)"
    meaning: "supply chains for x adjust in discrete order thresholds where each unit carries ~1/N probability of shifting production by N units"
  - symbol: "x"
    meaning: "a consumer product"
  - symbol: "m"
    meaning: "factory-farmed animal products"
premises:
  - label: "P1"
    text: "Given that raising and killing sentient animals for taste is morally unjustified when plant-based alternatives exist, the inefficacy objection excuses purchasing animal products only if an individual's purchases have zero or negligible expected impact on total animals bred and killed."
    formal: "E(m) → Z(m)"
    links:
      - title: "Name the Trait"
        href: "/arguments/name-the-trait"
      - title: "Vegan Diets"
        href: "/articles/vegan-diets"
  - label: "P2"
    text: "For any consumer product x whose supply chain adjusts in discrete order thresholds (e.g., 100 or 1,000 units), each purchase carries roughly a 1-in-N chance of crossing a threshold that shifts production by N units—so expected impact does not vanish."
    formal: "∀x(T(x) → ¬Z(x))"
    links:
      - title: "Inefficacy Objection to Veganism"
        href: "/articles/inefficacy-objection-to-veganism"
  - label: "P3"
    text: "Factory-farmed animal-product supply chains operate via discrete inventory and order thresholds."
    formal: "T(m)"
    links:
      - title: "Hypocrisy Arguments Against Veganism"
        href: "/articles/hypocrisy-arguments-against-veganism"
conclusion:
  label: "C"
  text: "Individual dietary choices matter in expected value, so the inefficacy objection fails to excuse purchasing animal products."
  formal: "∴ ¬E(m)"
buildsOn:
  - "name-the-trait"
relatedArticles:
  - "inefficacy-objection-to-veganism"
  - "hypocrisy-arguments-against-veganism"
  - "animal-rights"
relatedArguments:
  - "name-the-trait"
---

See the full breakdown of threshold probability math and market elasticity in [Inefficacy Objection to Veganism](/articles/inefficacy-objection-to-veganism). In other collective-action domains—such as voting, carbon emissions, or boycotts—we likewise evaluate expected impact rather than requiring a single action to guarantee a visible shift on its own.
