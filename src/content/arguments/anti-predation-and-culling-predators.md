---
title: "Pro Culling Predators"
area: "Ethics & Society"
summary: "If animal rights are the logical extension of trait-adjusted human rights, then just as humans have a right not to be hunted and eaten alive—and lethal defensive force is justified to save hunted humans—wild prey animals hold that same right, justifying culling predators (and exposing the inconsistency of vegans who defend predation, since animal agriculture counts as predation)."
confidence: 8
definitions:
  - symbol: "E(x)"
    meaning: "x is a sentient non-human animal covered by trait-adjusted human rights"
  - symbol: "H(x)"
    meaning: "x has a right not to be hunted and eaten alive, justifying lethal defensive force to protect x all else equal"
  - symbol: "C(x)"
    meaning: "culling predators (within ecological stability thresholds) is justified in principle to protect x"
  - symbol: "x"
    meaning: "a sentient being"
  - symbol: "p"
    meaning: "a wild prey animal"
premises:
  - label: "P1"
    text: "For any sentient being x covered by trait-adjusted human rights, x has a right not to be hunted and eaten alive, justifying lethal defensive force to protect x all else equal."
    formal: "∀x(E(x) → H(x))"
    links:
      - title: "Pro Animal Rights"
        href: "/arguments/name-the-trait"
      - title: "Culling Predators"
        href: "/articles/culling-predators"
  - label: "P2"
    text: "For any sentient being x with a right not to be hunted and eaten alive justifying lethal defensive force all else equal, culling predators within ecological stability thresholds is justified in principle to protect x."
    formal: "∀x(H(x) → C(x))"
    links:
      - title: "Ecological Objections"
        href: "/articles/culling-predators#ecological-objections"
  - label: "P3"
    text: "Wild prey animals are sentient non-human animals covered by trait-adjusted human rights."
    formal: "E(p)"
    links:
      - title: "Animal Rights"
        href: "/articles/animal-rights"
conclusion:
  label: "C"
  text: "Therefore, culling predators to protect wild prey animals is justified in principle under a consistent animal-rights ethic."
  formal: "∴ C(p)"
buildsOn:
  - "name-the-trait"
entails:
  - "anti-rewilding-and-displacing-nature"
relatedArticles:
  - "culling-predators"
  - "animal-rights"
---
