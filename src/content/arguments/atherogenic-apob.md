---
title: "Atherogenic ApoB"
area: "Nutrition & Health"
summary: "Converging Mendelian randomization, long-term prospective cohorts, and 49 randomized lipid-lowering trials establish that ApoB-containing lipoproteins (primarily LDL) causally drive atherosclerotic cardiovascular disease—with risk rising continuously by concentration and duration of exposure without a safe threshold."
confidence: 9
definitions:
  - symbol: "G(x)"
    meaning: "lifelong genetic reductions in x dramatically lower coronary heart disease risk regardless of gene pathway"
  - symbol: "T(x)"
    meaning: "randomized controlled trials lowering x via distinct receptor mechanisms consistently cut major vascular events even from very low baselines"
  - symbol: "C(x)"
    meaning: "x is a direct causal driver of atherosclerotic cardiovascular disease (ASCVD)"
  - symbol: "x"
    meaning: "a circulating lipoprotein biomarker"
  - symbol: "b"
    meaning: "ApoB-containing lipoproteins (primarily LDL)"
premises:
  - label: "P1"
    text: "For any circulating lipoprotein marker x, if lifelong genetic reductions across independent genes dramatically lower coronary disease and diverse randomized interventions lowering x consistently cut major vascular events in proportion to the reduction, then x is a direct causal driver of ASCVD."
    formal: "∀x((G(x) ∧ T(x)) → C(x))"
    links:
      - title: "LDL and Heart Disease"
        href: "/articles/ldl-and-heart-disease"
  - label: "P2"
    text: "Across 312,321 people in Mendelian randomization, each 1 mmol/L lifelong lower LDL-C cuts CHD by ~54.5% regardless of gene pathway, and multivariable MR confirms ApoB retains the robust independent causal signal."
    formal: "G(b)"
    links:
      - title: "Genetic Evidence"
        href: "/articles/ldl-and-heart-disease#genetic-evidence-mendelian-randomization"
      - title: "Why ApoB Is the Sharpest Marker"
        href: "/articles/ldl-and-heart-disease#why-apob-is-the-sharpest-marker"
  - label: "P3"
    text: "Across 49 randomized trials (312,175 participants), each 1 mmol/L reduction in LDL-C lowers major vascular events by 21–25% across statins, ezetimibe, diet, bile acid sequestrants, and PCSK9 inhibitors—even starting below 70 mg/dL."
    formal: "T(b)"
    links:
      - title: "Randomized Trials"
        href: "/articles/ldl-and-heart-disease#randomized-trials-lowering-ldl-lowers-events"
conclusion:
  label: "C"
  text: "Therefore, ApoB-containing lipoproteins are a direct, cumulative causal driver of atherosclerotic cardiovascular disease."
  formal: "∴ C(b)"
entails:
  - "saturated-fat-causes-heart-disease"
  - "atherogenic-dietary-cholesterol"
relatedArticles:
  - "ldl-and-heart-disease"
  - "saturated-fat"
  - "dietary-cholesterol"
---
