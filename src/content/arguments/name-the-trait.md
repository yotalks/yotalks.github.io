---
title: "Pro Animal Rights"
area: "Ethics & Society"
summary: "Animal rights are the logical extension of trait-adjusted human rights to all sentient beings. If humans hold a moral right not to be farmed and killed while non-human animals do not, there must be a morally relevant trait accounting for that difference—and every proposed trait either excludes some humans or licenses unacceptable harm against them."
confidence: 10
definitions:
  - symbol: "P(x)"
    meaning: "it is morally permissible to farm and kill x for taste or convenience"
  - symbol: "T(x)"
    meaning: "x lacks a morally relevant trait (or conjunction of traits) whose absence in a human would likewise make farming and killing that human permissible"
  - symbol: "x"
    meaning: "a sentient being"
  - symbol: "a"
    meaning: "a sentient non-human animal"
premises:
  - label: "P1"
    text: "For any sentient being x, if it is morally permissible to farm and kill x for taste or convenience, then x must lack some morally relevant trait (or conjunction of traits) whose absence in a human would likewise make farming and killing that human permissible."
    formal: "∀x(P(x) → T(x))"
    links:
      - title: "Animal Rights & Trait Rebuttals"
        href: "/articles/animal-rights"
  - label: "P2"
    text: "No morally relevant trait or conjunction of traits has been established whose absence in a human would make farming and killing that human permissible."
    formal: "¬T(a)"
    links:
      - title: "Common Trait Rebuttals"
        href: "/articles/animal-rights#common-rebuttals"
conclusion:
  label: "C"
  text: "To remain morally consistent while upholding basic human rights, it is not morally permissible to farm and kill sentient non-human animals for taste or convenience."
  formal: "∴ ¬P(a)"
entails:
  - "anti-predation-and-culling-predators"
  - "anti-rewilding-and-displacing-nature"
  - "abortion-sentience-framework"
relatedArticles:
  - "animal-rights"
---
