---
title: "College value-added"
area: "Ethics & Society"
subtopic: "Society, Law & Economics"
bottomLine: "Comparing the earnings of students from different colleges overstates what the college did by about a factor of two. Most of the raw gap is which students enrolled, and that much is settled. The opposite claim, that where you go makes no difference, usually comes from comparing students who held the same admission offers and chose differently. Tested against a causal benchmark, that design understates earnings gains by nearly an order of magnitude, because the students who turn down a more selective offer earn unusually well at the school they pick instead. Crossing a Texas public university's admission cut-off raised annual earnings at ages 28–30 by about $3,600. There is no single method that works for every outcome: typical controls get earnings about right and overstate degree completion, and the strict matched designs get degree completion right and understate earnings."
tags:
  - "society"
relatedArticles:
  - "adjusting-for-confounders"
  - "billionaires-and-economic-growth"
  - "evidence-hierarchy"
---

## The raw gaps are enormous

Students who attend MIT are nearly four times as likely to graduate as students who attend Alabama State (93% vs 25%) and earn nearly four times as much afterwards ($104,700 vs $27,700).
[College Scorecard](https://collegescorecard.ed.gov/)

They also arrive different. The average MIT matriculant scored 1530 of 1600 on the SAT, against 860 at Alabama State.
[NCES IPEDS](https://nces.ed.gov/ipeds/)

So the raw comparison is confounded by design, and the interesting question is how much of the gap survives. The quantity people want is a college's **value-added**: the effect of enrolling there rather than at the alternative, with student selection stripped out. → [Adjusting for confounders](/articles/adjusting-for-confounders)

## Four ways people try to measure it

| Method | What it compares | Who uses it |
| ------ | ---------------- | ----------- |
| **Raw means** | Mean outcomes of each college's students | College Scorecard, college guides, media rankings, state funding formulas |
| **Typical controls** | Regression adjustment for test scores, demographics, family income | [Chetty 2020](https://doi.org/10.1093/qje/qjaa005), the workhorse K-12 teacher and school model |
| **Matched applicants** | Students who applied to the same schools with identical test scores, either marginal for admission or choosing between similarly selective schools | Hoxby 2015 |
| **Matched admits** | Students choosing among the same set of realized admission offers | [Dale and Krueger 2002](https://doi.org/10.1162/003355302320935089) |

The logic of the last two is that where someone applied and what they were admitted to reveals ambition and ability that test scores and demographics miss. Applying to and getting into a selective school is itself a signal of the unobservables.

Each step up this ladder compresses the measured differences between colleges. Run on Texas administrative data covering every public high school graduate from 2004 to 2014, the interquartile spread in a college's earnings value-added falls like this:

| Method | Interquartile spread in earnings value-added |
| ------ | -------------------------------------------- |
| **Raw means** | $8,852 |
| **Typical controls** | $5,463 |
| **Matched applicants** | $3,552 |
| **Matched admits** | $2,107 |

This descending ladder is what gets quoted as proof that college choice does nothing. It can't carry that weight on its own. Each step removes some selection and may also remove some real effect, and nothing inside the ladder says which step is the right place to stop. That takes a benchmark from outside it.

## The benchmark

Texas public universities use fuzzy SAT/ACT cut-offs in admissions, which creates a regression discontinuity: applicants just above and just below a cut-off are alike, but one group gets in and the other doesn't.
[Mountjoy 2026](https://www.nber.org/papers/w32296)

That gives a causal estimate to test the observational methods against, using the framework built for K-12 school value-added.
[Angrist 2017](https://doi.org/10.1093/qje/qjx001)

The test is a regression of the actual effect of crossing a cut-off on the effect that the observational value-added measures predict, using discontinuities that span 28 Texas public universities. Its slope is the **forecast coefficient**:

- **A coefficient of 1** means the measure forecasts causal effects correctly.
- **Below 1** means it overstates the differences between colleges.
- **Above 1** means it understates them.

Crossing a cut-off raised real annualized earnings at ages 28–30 by $3,611 (SE 1,474), raised the chance of a bachelor's degree by 12 percentage points, and added 14.5 college credits. That is the number every method has to reproduce.
[Mountjoy and Hickman 2026](https://www.nber.org/papers/w36107)

## What the test finds

| Method | Earnings | Bachelor's degree |
| ------ | -------- | ----------------- |
| **Raw means** | 0.53 (p = .03 against 1) | 0.45 (p < .001) |
| **Typical controls** | 1.22 (p = .66) | 0.59 (p = .001) |
| **Matched applicants** | 2.43 (p = .15) | 0.87 (p = .48) |
| **Matched admits** | 7.94 (p = .06) | 0.94 (p = .75) |

Three patterns, and they don't point the same way.

**Raw means overstate everything by about a factor of two.** Coefficients sit at 0.4–0.5 for every outcome. Published league tables built on graduates' average earnings are measuring the student body about as much as the school. A balance test makes this concrete: replace each student's actual outcome with the outcome predicted from their pre-college characteristics alone, and the predicted schedule tracks the actual schedule closely.

**Typical controls fix earnings but not degrees.** Test scores and demographics are enough to recover earnings gains, and not enough for credits and degree completion, which stay overstated at about 0.6. Interacting every covariate with every college barely helps, so this isn't a functional-form problem.

**The strict designs fix degrees and break earnings.** Matched applicants and matched admits forecast educational attainment almost exactly. On earnings they go the other way, and the Dale-and-Krueger-style matched admit design understates the causal effect by nearly an order of magnitude. Its whole measured spread across colleges, $455 of cut-off-crossing effect, is an eighth of the $3,611 that actually happened.

## Why the strictest design undershoots

Conditioning on the admission offers someone held means the comparison runs between students who were admitted to the same places and chose differently. Choosing differently is not random.

Among marginal applicants at a cut-off, the students who were admitted to the more selective school and declined it earn substantially more at their less selective choice than:

1. **Applicants who ended up at that same less selective school by being rejected.** Same destination, but one group chose it and the other was sent there.
2. **Their own observationally identical peers at that school.** Same school, same test scores, same demographics, higher earnings.

The second comparison is the important one. It means the decliners' advantage isn't captured by anything in the pre-college data, so no amount of covariate adjustment recovers it. These students are selecting on their own idiosyncratic earnings potential at each school, in the sense of Roy (1951), and the thing they're selecting on is unobserved.

Weaker treatment can be ruled out as the explanation. Across all three designs the gap between the selective and less selective option is nearly identical in peer test scores, per-student spending and peer mean earnings, and untreated students complete close to zero credits at the target school, so they aren't quietly transferring in later.

Majors and industries look like the mechanism. The decliners finish more lucrative majors and work in higher-paying industries than both the rejected applicants and their observationally identical peers at the same school. Dale and Krueger themselves raised this possibility, that students who pick the less selective school despite getting into a more selective one may be the ones who gain most from going there, and this is what it looks like when it's true.

## What follows

**Raw rankings overstate by about a factor of two.** Anyone quoting the earnings gap between two colleges as the benefit of attending one is roughly doubling it.

**"Where you go doesn't matter" is the stronger claim, and the evidence doesn't reach it.** It rests on the design that fails hardest on earnings, and it fails in the direction of finding nothing. The honest statement is that most of the raw gap is selection and a real effect of a few thousand dollars a year survives it.

**The method has to match the outcome.** The same dataset makes typical controls the better choice for earnings and matched designs the better choice for degree completion. A single value-added number covering every outcome isn't available.

**Personalized rankings are harder still.** Different students do get different results at the same school, and they act on it, but the trait they act on isn't in any administrative dataset. → Recommending under uncertainty

## Limits

- **One state.** Texas is large and its higher education system is diverse, but these are Texas public high school graduates attending mostly Texas institutions.
- **Earnings come from state unemployment insurance records**, which cover about 90% of the civilian labor force and miss the self-employed, independent contractors, military and some other federal employees, and informal work. They also only cover employment in Texas, so anyone who leaves the state drops out of the earnings measure.
- **Earnings are measured at ages 28–30.** The patterns across methods are stable from year 7 after application through year 12, but nothing here speaks to mid-career divergence.
- **The cut-off estimates are local.** They identify the effect for applicants near an admission threshold, which is the policy-relevant group but not the average student.
