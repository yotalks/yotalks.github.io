---
title: "Anti Appeal to Nature"
area: "Philosophy & Science"
summary: "Claiming that a normal human physiological process cannot produce a negative health outcome entails that biological senescence never results in death—implying humans are immortal. Being natural or normal tells us nothing by itself about whether something is healthy or harmful."
confidence: 10
definitions:
  - symbol: "N"
    meaning: "the appeal-to-nature claim that no normal human physiological process results in a negative health outcome"
  - symbol: "P(x)"
    meaning: "humans normally undergo physiological process x"
  - symbol: "Q(x,y)"
    meaning: "process x results in negative health outcome y"
  - symbol: "x"
    meaning: "a normal physiological process"
  - symbol: "y"
    meaning: "a negative health outcome"
  - symbol: "s"
    meaning: "biological senescence (aging)"
  - symbol: "d"
    meaning: "death"
premises:
  - label: "P1"
    text: "If the appeal-to-nature premise holds, then for every normal physiological process x and negative health outcome y, if humans undergo x, then x does not result in y."
    formal: "N → ∀x∀y(P(x) → ¬Q(x,y))"
    links:
      - title: "Appeal to Nature"
        href: "/articles/appeal-to-nature"
  - label: "P2"
    text: "Humans normally undergo biological senescence (aging)."
    formal: "P(s)"
  - label: "P3"
    text: "Biological senescence results in death—a negative health outcome (humans are not immortal)."
    formal: "Q(s,d)"
    links:
      - title: "The Reductio"
        href: "/articles/appeal-to-nature#the-reductio"
conclusion:
  label: "C"
  text: "Therefore, the appeal-to-nature premise is false: being a normal or natural process does not make something harmless, and needing supplementation or medical intervention does not make a diet or treatment inferior."
  formal: "∴ ¬N"
relatedArticles:
  - "appeal-to-nature"
  - "vegan-diets"
---

The same principle applies to nutrition and medicine: evolution selects for reproductive fitness, not maximal lifespan or late-life health. What matters is human outcome data, not whether a nutrient arrives via food, fortification (such as folic acid in US grain preventing ~1,326 neural tube defects annually), or a supplement.
