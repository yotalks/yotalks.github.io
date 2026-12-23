---
title: "Transparency Doesn't Justify Harmful Recommendations"
area: "Research Methods"
summary: "Disclosing low confidence is an independent axis from whether an action is worth recommending. Being upfront about uncertainty neither licenses a harmful recommendation nor condemns a cheap, safe one—expected harm, acquisition cost, and reach must be evaluated directly."
confidence: 9
definitions:
  - symbol: "H(x)"
    meaning: "publicly recommending x carries substantial unexamined expected harm or silent sub-symptom risk relative to realistic counterfactuals"
  - symbol: "A(x)"
    meaning: "publicly recommending x is ethically and epistemically acceptable"
  - symbol: "J(x)"
    meaning: "transparently disclosing low confidence makes publicly recommending x acceptable"
  - symbol: "x"
    meaning: "a public health, diet, or performance recommendation"
premises:
  - label: "P1"
    text: "For any public recommendation x, if x carries substantial expected harm (especially silent damage accumulating below the symptom threshold) relative to realistic counterfactuals, publicly recommending x is not acceptable."
    formal: "∀x(H(x) → ¬A(x))"
    links:
      - title: "Recommending Under Uncertainty"
        href: "/articles/recommending-under-uncertainty"
  - label: "P2"
    text: "Transparently disclosing low confidence makes recommending x acceptable only if recommending x is actually acceptable."
    formal: "∀x(J(x) → A(x))"
    links:
      - title: "Transparency Is a Separate Axis"
        href: "/articles/recommending-under-uncertainty#transparency-is-a-separate-axis"
conclusion:
  label: "C"
  text: "Therefore, for any recommendation carrying substantial expected harm, being transparent about low confidence does not justify making that recommendation."
  formal: "∴ ∀x(H(x) → ¬J(x))"
relatedArticles:
  - "recommending-under-uncertainty"
  - "evidence-hierarchy"
---

The required confidence threshold scales with **reach and reliance**: institutions and creators whose outputs are acted on unexamined carry a much higher epistemic bar than a private individual deciding for themselves. And where damage accumulates silently below symptom thresholds, "stop if it bothers you" is not a safeguard.
