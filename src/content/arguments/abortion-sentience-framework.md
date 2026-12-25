---
title: "Anti Post-Sentient Abortions"
area: "Ethics & Society"
summary: "The exact same sentience boundary that grounds Animal Rights—rejecting speciesism as well as 'personhood' / psychological-continuity views that would license infanticide—entails that once a fetus becomes sentient, it holds a basic right against being killed. Voluntarily accepting the risk of pregnancy (consensual sex) and waiting until sentience emerges disqualifies aborting a sentient fetus absent a serious maternal health risk."
confidence: 6
definitions:
  - symbol: "S(x)"
    meaning: "x is sentient (possesses the capacity for conscious experience)"
  - symbol: "M(x)"
    meaning: "x holds a basic moral right against being killed (grounded in sentience rather than cognitive personhood)"
  - symbol: "V(x)"
    meaning: "the pregnant person voluntarily accepted the risk of pregnancy and waited until x became sentient without a serious maternal health risk"
  - symbol: "I(x)"
    meaning: "aborting x is morally unjustified"
  - symbol: "x"
    meaning: "a biological organism"
  - symbol: "f"
    meaning: "a post-sentient fetus resulting from a consensual, non-life-threatening pregnancy"
premises:
  - label: "P1"
    text: "Every sentient organism holds a basic moral right against being killed."
    formal: "∀x(S(x) → M(x))"
    links:
      - title: "Pro Animal Rights"
        href: "/arguments/name-the-trait"
      - title: "Personhood and Abortion"
        href: "/articles/personhood-and-abortion"
  - label: "P2"
    text: "For any organism x holding a basic moral right against being killed, if the pregnant person voluntarily accepted the risk of pregnancy and waited until x became sentient without a serious maternal health risk, then aborting x is morally unjustified."
    formal: "∀x((M(x) ∧ V(x)) → I(x))"
    links:
      - title: "Abortion Ethics"
        href: "/articles/abortion-ethics"
  - label: "P3"
    text: "A post-sentient fetus in a consensual, non-life-threatening pregnancy is sentient and the result of voluntarily accepted pregnancy risk."
    formal: "S(f) ∧ V(f)"
    links:
      - title: "Fetal Sentience"
        href: "/articles/fetal-sentience"
      - title: "Sentience and the Cortex"
        href: "/articles/sentience-and-the-cortex"
conclusion:
  label: "C"
  text: "Therefore, aborting a post-sentient fetus in a consensual pregnancy without a serious maternal health risk is morally unjustified."
  formal: "∴ I(f)"
buildsOn:
  - "name-the-trait"
relatedArticles:
  - "personhood-and-abortion"
  - "abortion-ethics"
  - "fetal-sentience"
  - "sentience-and-the-cortex"
  - "pregnancy-complications"
---
