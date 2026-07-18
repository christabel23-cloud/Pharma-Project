# Global Pharma & Biotech (2010-2026): a quick analysis

*Built with SQL over two clinical trial and biotech funding datasets (600 trials, 1,209 deals, 2010-2026).*

## What I looked at
1. Which therapy areas have the highest clinical trial success rates
2. Which sponsors run the most trials, and how well they perform
3. How biotech deal activity (count and value) has moved year over year
4. Where deal money actually goes (M&A vs VC vs IPO)
5. Whether strong trial years line up with strong funding years (a join across both tables)

## Key findings

**Oncology is the biggest bet in the industry — and the riskiest.**
It accounts for 180 of the 600 trials (30%) but has the lowest success rate of any therapy area (35%) and the only strongly negative average stock impact (-4.8%). Cardiovascular and respiratory trials are smaller in volume but succeed far more often (80% and 78%) and reward the stock price when they do.

**Trial volume doesn't predict trial quality.**
Pfizer runs the most trials (40) but only converts 52.5% into successes. AstraZeneca and Takeda run fewer trials but convert 61-63% — the more efficient bets, not just the biggest ones.

**2021 was the peak of the industry, by a clear margin.**
133 deals worth $263.4bn — both metrics roughly double a typical pre-2020 year — lining up with the COVID vaccine commercialization wave described in the dataset.

**M&A is where the real money is, even though VC is where the volume is.**
468 VC deals moved $105.9bn total. 193 M&A deals alone moved $1.67 trillion — average M&A deal size (~$8.7bn) dwarfs every other deal type.

## Why this matters
This is the kind of question a healthcare investor or biotech strategy team would actually ask: not "what happened" but "where is the risk-adjusted opportunity." Oncology gets the most capital and attention but has the weakest odds — that's a genuinely useful, non-obvious flag for anyone allocating R&D budget or evaluating a pipeline.

---
*Full SQL queries: see `pharma_analysis.sql`*
