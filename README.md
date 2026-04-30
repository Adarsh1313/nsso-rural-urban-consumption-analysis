# Rural vs Urban Consumption in Chhattisgarh — NSSO Survey Analysis

> Analyzes household consumption patterns in Chhattisgarh using the NSSO 68th Round survey, with outlier cleanup, district-level summarization, and a two-sample z-test comparing rural and urban total consumption.

---

## Problem Statement

State governments and policy researchers need to understand how household consumption differs across regions and between rural and urban populations to design food security and welfare interventions. This project takes the National Sample Survey 68th Round microdata, narrows it to Chhattisgarh, cleans the relevant consumption variables, and quantifies the urban-rural consumption gap with a formal hypothesis test.

---

## Dataset

| Property | Detail |
|----------|--------|
| Source | National Sample Survey Office (NSSO), 68th Round consumption expenditure survey, India. |
| Size | The full NSSO68 file has 384 columns; this project filters to Chhattisgarh (state code 22) and selects ~14 consumption variables. |
| Key Features | Rice, wheat, moong, milk, chicken, bread, beverages, food total, meals at home, district, sector (rural/urban). |
| Target Variable | Total household consumption (sum of selected food and beverage quantities). |

---

## Methodology

The pipeline runs in both R and Python so the same analysis can be reproduced in either environment. The steps are:

1. **Filter** the NSSO68 dataset to Chhattisgarh records.
2. **Subset** to the consumption variables that matter for this analysis.
3. **Impute missing values** in `Meals_At_Home` using the column mean.
4. **Remove outliers** using the IQR rule (1.5 × IQR fences) on `ricetotal_q` / `ricepds_v` and `chicken_q`, since these had the heaviest right tails.
5. **Map** numeric district and sector codes to readable names (Raipur, Durg, Bilaspur, etc.; Rural / Urban).
6. **Aggregate** consumption by district and region to surface the highest- and lowest-consuming areas.
7. **Test** whether the difference in mean total consumption between rural and urban households is statistically significant using a two-sample z-test.

---

## Results

The z-test gives strong evidence that mean consumption differs between rural and urban Chhattisgarh — the p-value is effectively zero, so the null of "no difference" is rejected at any standard significance level.

<!-- Metrics source: notebook cell outputs -->

| Metric | Score | What It Means |
|--------|-------|---------------|
| Z-statistic (rural vs urban total consumption) | 9.15 | The two group means are about 9 standard errors apart — a very large gap relative to sampling noise. |
| P-value | < 0.001 (≈ 5.87 × 10⁻²⁰) | The probability of seeing a gap this large by chance, if rural and urban had the same true mean, is essentially zero. |
| Top 3 consuming districts | Raipur (≈14,910), Durg (≈12,130), Bilaspur (≈8,845) | Consumption is concentrated in the state's largest urban-industrial districts. |

---

## Key Findings

- Rural and urban households in Chhattisgarh have a statistically significant gap in total food consumption — the question is no longer "is there a difference" but "how much."
- Raipur, Durg, and Bilaspur dominate state-level consumption, mirroring their roles as the main population and economic centres.
- The right-tailed outliers in rice and chicken consumption matter — leaving them in distorts both the district summaries and the z-test, so IQR trimming was essential.

---

## Tech Stack

| Tool | Purpose |
|------|---------|
| R | Primary analysis language for the `.R` script. |
| dplyr, tidyr | Filtering, grouping, and reshaping the NSSO subset. |
| BSDA | Two-sample z-test (`z.test`) with user-specified population standard deviations. |
| ggplot2 | Visual checks during cleaning. |
| Python 3.x | Parallel implementation in the `.ipynb`. |
| pandas, numpy | Data subset, missing-value imputation, group aggregation. |
| matplotlib | Boxplots used to confirm outlier behaviour before IQR trimming. |
| statsmodels (`weightstats.ztest`) | Same hypothesis test as the R `BSDA::z.test`. |

---

## How to Run

R version:

```bash
git clone https://github.com/Adarsh1313/SCMA-A1a-Adarsh
cd SCMA-A1a-Adarsh
Rscript packages.R
Rscript consumption_analysis.R
```

Python version:

```bash
pip install -r requirements.txt
jupyter notebook consumption_analysis.ipynb
```

You will need the underlying NSSO68 file to re-run from scratch; the `chhattisgarh_consumption_subset.csv` in this repo is the cleaned subset that the script produces.

---

## Future Scope

- Add a small CLI wrapper so the same pipeline runs on any state code, not just Chhattisgarh, without code edits.
- Replace the hard-coded district name mapping with a lookup table loaded from the official NSSO district appendix.
- Extend the analysis to multi-round NSSO data (66th, 68th, etc.) to track how the rural-urban consumption gap evolves over time.
