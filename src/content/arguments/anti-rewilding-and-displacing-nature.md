---
title: "Anti Rewilding"
area: "Ethics & Society"
summary: "Extending trait-adjusted human rights to animals implies sentient animals have a right not to be bred or released into wild ecosystems defined by routine predation, starvation, and disease—making intentional rewilding morally unjustified."
confidence: 7
definitions:
  - symbol: "S(x)"
    meaning: "x is a sentient being covered by trait-adjusted human rights"
  - symbol: "R(x)"
    meaning: "x has a right not to be bred or placed into wild conditions of routine predation, starvation, and disease"
  - symbol: "J(x)"
    meaning: "intentionally rewilding x into wild ecosystems is morally justified"
  - symbol: "x"
    meaning: "a sentient being"
  - symbol: "a"
    meaning: "a wild sentient animal"
premises:
  - label: "P1"
    text: "For any sentient being x covered by trait-adjusted human rights, x has a right not to be bred or placed into wild conditions of routine predation, starvation, and disease."
    formal: "∀x(S(x) → R(x))"
    links:
      - title: "Pro Animal Rights"
        href: "/arguments/name-the-trait"
  - label: "P2"
    text: "For any sentient being x with a right not to be bred or placed into wild conditions of routine predation, starvation, and disease, intentionally rewilding x into wild ecosystems is not morally justified."
    formal: "∀x(R(x) → ¬J(x))"
    links:
      - title: "Pro Culling Predators"
        href: "/arguments/anti-predation-and-culling-predators"
  - label: "P3"
    text: "A wild sentient animal is a sentient being covered by trait-adjusted human rights."
    formal: "S(a)"
    links:
      - title: "Animal Rights"
        href: "/articles/animal-rights"
conclusion:
  label: "C"
  text: "Therefore, intentionally rewilding wild sentient animals into wild ecosystems is not morally justified."
  formal: "∴ ¬J(a)"
buildsOn:
  - "name-the-trait"
  - "anti-predation-and-culling-predators"
entails:
  - "pro-displacing-nature"
relatedArticles:
  - "culling-predators"
  - "animal-rights"
  - "wild-animal-suffering"
---

This position sits directly downstream of [Pro Animal Rights](/arguments/name-the-trait) and [Pro Culling Predators](/arguments/anti-predation-and-culling-predators): romanticizing "untouched nature" ignores that wild habitats are dominated by predation, parasitism, and starvation. It connects directly to [Pro Displacing Nature](/arguments/pro-displacing-nature).
