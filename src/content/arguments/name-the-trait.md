---
title: "Name the Trait (Animal Rights Consistency)"
area: "Animal Ethics"
summary: "If humans hold moral value protecting them from being farmed and killed for food while non-human animals do not, there must be a morally relevant trait (or set of traits) absent in animals that justifies the difference. In practice, every proposed trait either excludes some humans or licenses unacceptable harm against them."
confidence: 9
definitions:
  - symbol: "H(x)"
    meaning: "x is a human"
  - symbol: "A(x)"
    meaning: "x is a sentient non-human animal"
  - symbol: "V(x)"
    meaning: "x has moral value sufficient to make farming and killing x for taste/convenience wrong"
  - symbol: "T(x)"
    meaning: "x possesses the proposed morally relevant trait (or trait cluster)"
premises:
  - label: "P1"
    text: "If humans have moral value that non-human animals lack, then there is some trait (or combination of traits) present in humans and absent in animals that accounts for that moral difference."
    formal: "∀x∀y ((H(x) ∧ A(y) ∧ V(x) ∧ ¬V(y)) → ∃T (T(x) ∧ ¬T(y)))"
    links:
      - title: "Animal Rights & Trait Rebuttals"
        href: "/articles/animal-rights"
  - label: "P2"
    text: "For any proposed trait T, if a human lacked T (or had T to the same degree as a non-human animal), it would still be wrong to farm, exploit, and kill that human for food."
    formal: "∀x ((H(x) ∧ ¬T(x)) → V(x))"
    links:
      - title: "Common Trait Rebuttals"
        href: "/articles/animal-rights#common-rebuttals"
  - label: "P3"
    text: "Therefore, no proposed trait T successfully separates morally valuable humans from sentient non-human animals without either contradicting P2 or conceding that animals also have moral value."
    formal: "¬∃T (∀x (V(x) ↔ T(x)) ∧ ∀y (A(y) → ¬T(y)))"
conclusion:
  label: "C"
  text: "To remain morally consistent while upholding basic human rights, sentient non-human animals must be granted trait-adjusted moral value that protects them from being farmed and killed for food."
  formal: "∴ ∀y (A(y) → V(y))"
relatedArticles:
  - "animal-rights"
---

## Key objections

### "It assumes moral objectivism"
It does not. A logical contradiction is a contradiction regardless of your metaethical framework—whether morality is objective, subjective, or preference-based. Claiming both that trait *T* is necessary for moral value and that a human lacking *T* still retains moral value is internally inconsistent.

### "It assumes morality is based on traits"
Here, "trait" simply refers to any contextual factor—intrinsic or extrinsic, relational or non-relational—that could differentiate a human from a non-human animal. Asking whether reducing a human to the traits of a non-human animal would strip their moral value does not restrict what kind of property someone may propose.

See the full breakdown of biology, cognition, religion, culture, and usefulness rebuttals in [Animal Rights](/articles/animal-rights).
