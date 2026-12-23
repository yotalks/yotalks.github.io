---
title: "Nutritional Epidemiology Carries Causal Signal"
area: "Research Methods"
summary: "Dismissing cohort studies purely for being \"correlational\" fails under the Duhem–Quine thesis because all empirical findings—including RCTs—are correlational. Meta-epidemiological comparisons of 950+ nutrition RCTs and 750+ cohorts show ~92% aggregate agreement when exposures match dietary intake, meaning well-done cohorts carry genuine causal signal when trials are absent (while still ranking below well-done RCTs)."
confidence: 8
definitions:
  - symbol: "D"
    meaning: "dismissing observational nutrition studies solely on the grounds that they are \"correlational\" is a valid methodological objection"
  - symbol: "A"
    meaning: "all empirical scientific findings (including randomized controlled trials) are correlational under the Duhem–Quine thesis"
  - symbol: "R"
    meaning: "intake-matched prospective nutrition cohorts agree with randomized controlled trials meaningfully better than chance on average"
  - symbol: "S"
    meaning: "well-conducted prospective nutrition cohorts provide genuine causal signal when RCTs are unavailable (while remaining subordinate to well-done RCTs)"
premises:
  - label: "P1"
    text: "If all empirical scientific findings—including randomized trials, which observe outcomes following an intervention—are correlational under the Duhem–Quine thesis, then being \"correlational\" is not a valid basis for dismissing observational studies."
    formal: "A → ¬D"
    links:
      - title: "Nutritional epidemiology — All findings are correlational"
        href: "/articles/nutritional-epidemiology#all-findings-are-correlational"
      - title: "Wikipedia: Duhem–Quine thesis"
        href: "https://en.wikipedia.org/wiki/Duhem%E2%80%93Quine_thesis"
  - label: "P2"
    text: "Under the Duhem–Quine thesis, all empirical scientific findings are correlational."
    formal: "A"
  - label: "P3"
    text: "If intake-matched prospective nutrition cohorts agree with randomized trials meaningfully better than chance, then well-conducted cohorts carry genuine causal evidence when RCTs do not exist (even though RCTs still outrank cohorts when both exist)."
    formal: "R → S"
    links:
      - title: "Nutritional epidemiology — What agreement tells us"
        href: "/articles/nutritional-epidemiology#what-agreement-tells-us"
      - title: "Evidence hierarchy"
        href: "/articles/evidence-hierarchy"
  - label: "P4"
    text: "Meta-epidemiological reviews matching 950+ nutrition RCTs against 750+ cohorts (Schwingshackl 2021; Stadelmaier 2024–2026) find ~92% aggregate concordance when both measure dietary intake (RoRR 0.98, I² = 4%) and 53 of 64 PI/ECO-matched pairs agreeing by direction and confidence interval—with discordance driven largely by mismatched exposures (supplements vs blood levels) and risk of bias, even factoring in Calkins 2026's critique of small noisy effects."
    formal: "R"
    links:
      - title: "Schwingshackl 2021 (950 RCTs vs 750 cohorts)"
        href: "https://pubmed.ncbi.nlm.nih.gov/34526355/"
      - title: "Stadelmaier 2025 (64 matched pairs)"
        href: "https://pubmed.ncbi.nlm.nih.gov/39838444/"
      - title: "Stadelmaier 2026 (Reply to Calkins)"
        href: "https://pubmed.ncbi.nlm.nih.gov/41957603/"
conclusion:
  label: "C"
  text: "Therefore, dismissing nutritional epidemiology merely as \"correlational\" fails, and well-done nutrition cohorts provide real causal signal when RCTs are absent (while still ranking below RCTs when both exist)."
  formal: "∴ ¬D ∧ S"
relatedArticles:
  - "nutritional-epidemiology"
  - "evidence-hierarchy"
  - "adjusting-for-confounders"
---
