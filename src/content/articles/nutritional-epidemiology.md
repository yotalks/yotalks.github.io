---
title: "Nutritional epidemiology"
area: "Research Methods"
bottomLine: "Dismissing \"correlational studies\" doesn't work, because all scientific findings are correlational in the end, trials included. In nutrition, meta-analyses of cohort studies agree closely with meta-analyses of randomized trials when both measure dietary intake rather than supplements, though individual pairs still disagree and a pooled ratio near 1 can partly reflect many small, null effects. Common blanket dismissals—that relative risks below 2 are noise, that FFQ errors invalidate cohorts, that \"healthy user bias\" explains everything, or that Bradford Hill requires a strict checklist—don't hold up mathematically or empirically. RCTs still outrank cohorts when both exist, but well-controlled cohorts remain informative outcome evidence when trials don't exist."
tags:
  - "research-methods"
relatedArticles:
  - "adjusting-for-confounders"
  - "evidence-hierarchy"
  - "observational-study-designs"
  - "mendelian-randomization"
---

## All findings are correlational

Those that say we cannot use "correlational studies" are confused, because as per Duhem-Quine's thesis, all scientific findings are correlational. The state of being "correlational" isn't a differential property between any modes of scientific investigation. Like intervention studies are just a form of observational study because you're just observing what happens when you intervene.
[Wikipedia: Duhem–Quine thesis](https://en.wikipedia.org/wiki/Duhem%E2%80%93Quine_thesis)
→ [Observational study designs](/articles/observational-study-designs)

## Cohort studies agree with RCTs

This enormous meta-analysis compared the results of 950 nutritional RCTs to results from 750 prospective cohort studies. The results in aggregate from nutritional epidemiology are consistent with results from nutritional RCTs around 92% of the time when comparing intakes to intakes (without supplements).
[Schwingshackl 2021](https://pubmed.ncbi.nlm.nih.gov/34526355/)

The study matched 97 diet-disease pairs, built on more than 950 trials and 750 cohort studies. Across all binary outcomes, trial results were on average a little closer to null than cohort results (ratio of risk ratios 1.09, 1.04–1.14), with wide prediction intervals. Most of the differences came from comparing different exposures, especially supplements in trials against blood nutrient levels in cohorts (1.29, 1.17–1.42). When both looked at dietary intake, the results were nearly identical (0.98, 0.93–1.04) with almost no heterogeneity (I² = 4%). The authors are members of the GRADE working group.

Across 23 comparisons of meta-analytically summated findings from both bodies of evidence, only 2 comparisons showed discordance. This means nutritional epidemiology tends to replicate in RCTs in the supermajority of cases. If not RCTs, I don't know what one would use as a goalpost for high evidential quality, and given that, the current evidence suggests nutritional epidemiology is highly validated methodology if RCTs are used as the standard. If one places high credence in RCTs, it's unclear why they wouldn't also place high credence in nutritional epidemiology.

## Agreement between individual studies

A replication study of 82 pairs of RCT and cohort evidence from 51 nutrition systematic reviews found the same thing: on average, the two gave similar results (ratio of risk ratios 1.04, 0.99–1.10). The prediction interval was wide (0.77–1.41), and most disagreement came from the trials and cohorts not asking the same question, especially comparing different types of intake or exposure.
[Stadelmaier 2024](https://pubmed.ncbi.nlm.nih.gov/38177572/)

The same group then matched 64 individual nutrition RCTs to individual cohort studies by population, intervention/exposure, comparator and outcome (PI/ECO). On average the effect estimates agreed (ratio of risk ratios 1.00, 0.91–1.10, across 54 pairs with binary outcomes). Judged by direction of effect and confidence intervals, 53 of 64 pairs agreed and 11 disagreed. Most cohort studies had "some concerns" (47%) or a "high risk of bias" (48%), mainly from inadequate control of confounding, and risk of bias explained more of the disagreement than how closely the pairs were matched.
[Stadelmaier 2025](https://pubmed.ncbi.nlm.nih.gov/39838444/)
[Stadelmaier 2026](https://pubmed.ncbi.nlm.nih.gov/41957603/)

## Is the agreement just chance?

A pooled ratio of risk ratios near 1 only shows that cohorts don't systematically overestimate or underestimate effects compared to trials. It doesn't show that each cohort got the same answer as its matching trial.

A reanalysis of the 54 binary pairs above randomly reshuffled which cohort was paired with which trial, 10,000 times. The shuffled pairs gave a pooled ratio near 1 almost every time (99.96% fell inside the original confidence interval), and the real pairing wasn't distinguishable from random pairing (p = 0.12). Proper matching didn't make individual pairs agree more closely than random pairs did (p = 0.21). A precision-weighted measure did favor the real pairs (p = 0.008), but 4 pairs carried 55% of the weight. Using a stricter definition of agreement from the authors' earlier work (both significantly positive, both significantly negative, or both with confidence intervals between 0.85 and 1.15), only 7 of 54 pairs (13%) agreed. The reanalysis argues this happens because nutrition effects are small and estimates are imprecise, so averaging many near-null results lands near 1 regardless.
[Calkins 2026](https://pubmed.ncbi.nlm.nih.gov/41957646/)

The original authors replied that they never treated the pooled ratio as proof of agreement on its own. Their conclusion also rested on 53 of 64 pairs agreeing by direction and confidence interval, and on disagreement being more likely when pairs were less similar, came from different countries, had different follow-up lengths or had different risk of bias. They agreed that PI/ECO matching alone doesn't capture everything that matters for comparing study types, and that showing shuffled pairs average to 1 is neither surprising nor a sign that the paired results are invalid.
[Stadelmaier 2026](https://pubmed.ncbi.nlm.nih.gov/41957603/)

## Food frequency questionnaires

Most diet cohorts measure intake with a food frequency questionnaire, asking how often someone ate each of a long list of foods over the past year.
[EPIC FFQ](http://www.srl.cam.ac.uk/epic/epicffq/ffq.pdf)

Validation against blood biomarkers is mixed. In 38 older adults, FFQ estimates were reliable on repeat administration for 88% of nutrients, and FFQ long-chain fatty acids (EPA, DHA, r = 0.39) and carotenoids (r = 0.41–0.49) correlated with plasma markers—but those significant correlations appeared **only in cognitively intact participants**, disappearing in those with mild cognitive impairment. That shows memory deficits attenuate FFQ validity rather than the instrument being random noise across the board.
[Bowman 2011](https://pmc.ncbi.nlm.nih.gov/articles/PMC3042482/)

Two points limit how much FFQ noise undermines diet cohorts:

- **Random error vs. systematic directional bias:** In large samples, random (non-differential) recall error cancels out or attenuates true effects toward the null rather than creating spurious associations in one direction. Claiming FFQ inaccuracy produced a false positive requires demonstrating a **systematic directional bias** between comparison groups, not just pointing out that self-report is imperfect.
- **Granularity of the question:** The accuracy a questionnaire needs scales with the granularity of the comparison. Sorting people into vegan, vegetarian, and omnivore groups needs only that they report whether and roughly how often they ate animal products—errors within a category don't reclassify anyone. Pinning down exact microgram intakes of a single nutrient is a far stronger demand on the same instrument, and that's where validation studies find the weakness.

## Relative risk cutoffs and prevalence ceilings

A common dismissal in nutrition debates is that any observational **relative risk (RR) below 2.0** is too small to be meaningful. That rule ignores basic math:

- **Mathematical ceilings on RR:** The maximum possible RR is bounded by the reference group's baseline risk: `Max RR = 100% ÷ baseline risk`. For a rare disease with 0.1% baseline risk, RRs can easily reach 10–100 (like smoking and lung cancer). For a common outcome like cardiovascular mortality (~25% lifetime risk), the **mathematical ceiling on RR is 4**, so an RR of 1.3–2.2 already spans a large share of the possible range.
- **Small RRs on common diseases mean large absolute effects:** In Adventist Health Study 2, male vegans vs. non-vegetarians had HR 0.45 for ischemic heart disease mortality (inverted: 2.2) and HR 0.58 for total CVD mortality (inverted: ~1.7) ([Orlich 2013](https://pubmed.ncbi.nlm.nih.gov/23836264/)). Applied to a 25% baseline CVD risk, an RR of 0.58 shifts risk to ~14.5%—roughly a **10.5 percentage point absolute risk reduction**, far larger than a huge RR on a rare disease.
- **Why cited small-RR false alarms failed:** Critiques arguing against RRs under 2 (e.g., [Shapiro 2004](https://pubmed.ncbi.nlm.nih.gov/15255093/)) rely heavily on low-incidence cancers or small, short-follow-up studies. For example, the often-cited calcium channel blocker and cancer association (HR 1.72) came from only 47 cancer events among 451 users followed for under 4 years ([Pahor 1996](https://pubmed.ncbi.nlm.nih.gov/8757150/)). Relative risk cutoffs cannot be judged without baseline prevalence, sample size, and follow-up duration.

## Healthy user bias vs. multicollinearity

"Healthy user bias" is routinely invoked as a catch-all dismissal of nutritional epidemiology, but it conflates two separate issues and often fails on its own terms:

- **Selection bias vs. multicollinearity:** Strictly speaking, *healthy user bias* is a **selection bias** in who enrolls in a study (for example, recruiting volunteers who already believe a diet helped their medical condition). What critics usually describe in prospective diet cohorts—lifestyle behaviors like exercise, smoking, and vegetable intake covarying with each other—is **confounding / multicollinearity**.
- **Regression diagnostics:** In multivariable regression, severe multicollinearity among covariates inflates standard errors and **widens confidence intervals**. When adjusted models retain tight confidence intervals and statistically independent associations, severe multicollinearity is not collapsing the estimate → [Adjusting for confounders](/articles/adjusting-for-confounders).
- **Direction of bias cannot simply be assumed:** Naming "healthy user bias" without demonstrating its direction is hand-waving—bias can just as easily run *against* an observed finding. For example, critics often claim both that seed oils are concentrated in unhealthy ultra-processed foods *and* that their inverse association with heart disease in cohorts is explained away by healthy user bias, which points in opposite directions. Similarly, cigarettes were widely advertised as healthy before the 1950s, yet early smoking cohorts—many of which adjusted only for age and sex—still detected their harms cleanly.

## Bradford Hill viewpoints and causal inference

Critics frequently treat **Austin Bradford Hill's (1965)** nine viewpoints (strength, consistency, specificity, temporality, biological gradient, plausibility, coherence, experiment, analogy) as a mandatory checklist where failing any single item—such as RR < 2 or lacking a confirmed mechanism—rules out causation.

Hill explicitly rejected using them that way: *"None of my nine viewpoints can bring indisputable evidence for or against the cause-and-effect hypothesis and none can be required as a sine qua non"* ([Hill 1965](https://pubmed.ncbi.nlm.nih.gov/14283879/)). Even a known biological mechanism is not strictly required for a causal inference; the viewpoints are heuristics for judging whether any alternative explanation is equally or more plausible than cause and effect.

## Symmetry breakers

Blanket objections to nutritional epidemiology—no long-term hard-outcome RCTs, modest relative risks, self-reported exposure, and potential healthy-user confounding—apply equally to exposures almost everyone accepts as harmful:

- **Secondhand smoke and CVD** (modest RRs, no hard-outcome RCTs, self-reported exposure, lifestyle confounding)
- **Obesity and CVD** (no long-term hard-outcome RCTs randomizing people to gain weight, modest RRs, lifestyle confounding)
- **Ultra-processed foods and chronic disease** (relies on the same FFQ cohorts, modest RRs, and covariate adjustment)
- **Classic smoking cohorts** (often adjusted far less thoroughly—frequently age and sex alone—than modern nutritional cohorts)

Accepting observational evidence on those exposures while rejecting nutritional epidemiology on identical methodological grounds is special pleading rather than a consistent epistemic standard.

## Outside nutrition

In medicine more broadly, observational studies and trials also tend to agree on average:
- Across 136 reports on 19 treatments from 1985 to 1998, observational and randomized estimates were usually similar, and only 2 of 19 pooled observational effects fell outside the trials' 95% confidence interval. [Benson 2000](https://pubmed.ncbi.nlm.nih.gov/10861324/)
- A Cochrane review of 34 methodological reviews (2,869 RCTs and 3,924 observational studies) found no or only a very small difference between the two (ratio of ratios 1.08, 1.01–1.15), with 23 of 34 reviews in agreement on average. The certainty of this evidence was rated low. [Toews 2024](https://pubmed.ncbi.nlm.nih.gov/38174786/)

Agreement is far from guaranteed in individual reviews, though. In 220 clinical systematic reviews that pooled RCTs with non-randomized studies, 35.5% had estimates that disagreed qualitatively, and adding the non-randomized studies changed the direction of the RCT result in 36%.
[Mei 2024](https://pubmed.ncbi.nlm.nih.gov/39623370/)

## What agreement tells us

There are two separate claims here:
1. Observational studies can stand in for RCTs.
2. Observational studies carry some causal evidence even without RCTs.

The first doesn't follow from any of this: if an RCT and an equally well-done cohort study disagree, the RCT should win. The second can be true even if cohorts and trials only agree around two-thirds of the time. If agreement were no better than chance, a cohort result would tell us nothing about what a trial would find, but any agreement above chance shifts the odds. So when there are no RCTs, well-done cohort studies are the best evidence available, with a real chance the trials will disagree once they're done.

Disagreement is not the thing that would make a tier useless. A tier that pointed the wrong way every time would be as informative as one that pointed the right way, since inverting it would recover the trial result. It is agreement at chance that carries no information, which is why the strongest version of the sceptical claim here is not that cohorts never replicate but that their agreement is indistinguishable from chance → [Evidence hierarchy](/articles/evidence-hierarchy).

How far above chance nutrition cohorts get is the open question. Nutrition trials tend to have small effects, wide confidence intervals and many null results, which makes agreement by chance more likely and the true signal harder to see than in drug research. Since risk of bias explained more of the disagreement than how closely studies were matched, cohorts with better control of confounding may agree more closely.

The same exercise has been run outside nutrition, testing observational estimates of what a college does to earnings against causal estimates from admission cut-offs. There the finding was that the crudest comparison overstated the effect by about a factor of two and the most heavily controlled one understated it.

*See also: [Evidence hierarchy](/articles/evidence-hierarchy)*
