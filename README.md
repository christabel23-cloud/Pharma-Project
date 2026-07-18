# Global Pharma & Biotech Analysis (2010-2026)

A SQL analysis of the global pharma and biotech industry, using two datasets: 599 clinical trial outcomes and 1,208 biotech funding deals from 2010-2026, covering the GLP-1 boom, the COVID vaccine era, and the rise of gene therapy.

Built as a hands-on project to practice writing real analytical SQL: aggregations, grouping, and a multi-table join.

## Data

Sourced from a public Kaggle dataset ("Global Healthcare & Pharma 2010-2026"), anchored to public materials including the FDA Drug Approvals database, SEC 10-K filings, ClinicalTrials.gov, and the IHME Global Burden of Disease Study.

| File | Rows | Description |
|---|---|---|
| `data/clinical_trials.csv` | 599 | Trial outcomes by sponsor, therapy area, phase, and estimated stock impact |
| `data/biotech_funding.csv` | 1,208 | M&A, VC, and IPO deals with value and deal type |

## Setup

1. Create a database and run the schema script:
   ```sql
   CREATE DATABASE pharma_analysis;
   USE pharma_analysis;
   SOURCE sql/01_schema_and_load.sql;
   ```
2. Load the two CSVs into their matching tables (easiest in DBeaver: right-click the table → **Import Data** → select the CSV → map columns automatically).
3. Run the analysis queries in `sql/02_analysis_queries.sql`.

## Key findings

**Oncology gets the most investment and has the weakest odds.**
It's 30% of all trials (180 of 599) but has the lowest success rate of any therapy area (35%) and the only strongly negative average stock impact (-4.8%). Cardiovascular and respiratory trials are less common but succeed 78-80% of the time.

**Trial volume doesn't predict trial quality.**
The most active sponsor (Pfizer, 40 trials) converts 52.5% of trials into successes. AstraZeneca and Takeda run fewer trials but hit 61-63% — more selective, not just bigger.

**2021 was the industry's peak year.**
133 deals worth $263.4bn, roughly double a typical pre-2020 year, align with the COVID vaccine commercialisation wave.

**M&A dominates deal value despite low deal count.**
468 VC deals moved $105.9bn total. Just 193 M&A deals moved $1.67 trillion combined — average deal size (~$8.7bn) dwarfs every other deal type.

## Structure

```
├── data/                       # raw CSVs
├── sql/
│   ├── 01_schema_and_load.sql  # table definitions + load instructions
│   └── 02_analysis_queries.sql # the 5 analysis queries
└── README.md
```

## Tools used

MySQL and SQLite (via DBeaver)
