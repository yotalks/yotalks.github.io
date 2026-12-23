---
title: "Luigi Mangione & Domestic Terrorism"
area: "Ethics & Society"
summary: "Under the FBI/DHS statutory definition (18 USC § 2331(5)), committing violent criminal acts dangerous to human life within the US to intimidate civilians or further domestic ideological goals analytically constitutes 'domestic terrorism'—a separate question from whether state terrorism criminal charges meet evidentiary standards in court."
confidence: 9
definitions:
  - symbol: "T(x)"
    meaning: "x's conduct analytically satisfies the FBI/DHS statutory definition of domestic terrorism (18 USC § 2331(5))"
  - symbol: "V(x)"
    meaning: "x commits violent criminal acts dangerous to human life primarily within the United States"
  - symbol: "I(x)"
    meaning: "x acts to intimidate civilians or further ideological/policy goals stemming from domestic influences"
  - symbol: "x"
    meaning: "an individual"
  - symbol: "m"
    meaning: "the perpetrator of the UnitedHealthcare CEO killing (alleged to be Luigi Mangione, who has pleaded not guilty)"
premises:
  - label: "P1"
    text: "Under the FBI and DHS statutory definition (18 USC § 2331(5)), an individual's conduct constitutes domestic terrorism if and only if they commit violent criminal acts dangerous to human life within the US intended to intimidate civilians or further domestic ideological goals."
    formal: "∀x(T(x) ↔ (V(x) ∧ I(x)))"
  - label: "P2"
    text: "The killing of the UnitedHealthcare CEO was a violent criminal act dangerous to human life committed within the United States."
    formal: "V(m)"
  - label: "P3"
    text: "The act was carried out to further ideological/policy grievances against the health-insurance industry and intimidate industry leadership."
    formal: "I(m)"
conclusion:
  label: "C"
  text: "Therefore, as an analytical matter of definition, the perpetrator's act fits the FBI/DHS definition of domestic terrorism—independently of how specific state criminal counts are adjudicated."
  formal: "∴ T(m)"
relatedArticles:
  - "definitions"
  - "us-healthcare-spending"
---

## Legal distinction

FBI and DHS reports define domestic terrorism using **18 USC § 2331(5)** ([FBI and DHS definitions](https://www.fbi.gov/file-repository/fbi-dhs-domestic-terrorism-definitions-terminology-methodology.pdf)). There is no standalone federal criminal charge called "domestic terrorism," so the descriptive label and courtroom charges are separate questions. Mangione has pleaded not guilty; in September 2025, a New York judge dismissed the state terrorism counts for insufficient evidence while keeping the second-degree murder charge ([AP via WTOP 2025](https://wtop.com/national/2025/09/new-york-judge-tosses-terrorism-charges-against-luigi-mangione-lets-murder-count-stand-in-unitedhealthcare-ceo-killing)).
