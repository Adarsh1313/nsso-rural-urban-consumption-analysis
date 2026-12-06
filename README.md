# Rural vs Urban Consumption in Chhattisgarh

*Do rural and urban households in one Indian state really eat differently, or does it only look that way?*

> A policy analyst has one number for "average household consumption" in a state. It hides two very different kitchens: one in a village, one in a city.

I took the National Sample Survey (NSSO) 68th round, cut it down to Chhattisgarh, cleaned it, and tested whether the rural-urban gap is real.

![Distribution of household consumption, rural vs urban](docs/assets/rural-vs-urban.png)

## Why I built it

Averages for a whole state are easy to quote and easy to get wrong. Rural and urban families buy different things, in different amounts, from different places.

The survey has 384 columns per household. I wanted to know if a plain, honest test on a handful of food items could show a real difference, and how much of it survives careful cleaning.

## What I found

- **The gap is real.** After cleaning, 1,329 rural households average 6.94 on my consumption index against 5.75 for 655 urban ones.
- **It is statistically solid.** A two-sample z-test with the population spreads set in the R script gives z of about 10. With the spreads taken from the sample itself, z is still about 3.7 (p below 0.001).
- **It lives in the tail.** Both groups have a median of 3.0. Most households look alike; the difference comes from rural households with larger baskets.
- **Outliers matter.** Rice and chicken have very heavy right tails. Trimming them (1.5 x IQR) changes the district totals and the test.

## How it's built

R for the main script, with a matching pandas and statsmodels notebook.

- Filter to Chhattisgarh (state code 22), keep a small set of food variables.
- Fill missing meal counts with the column mean, trim outliers with the IQR rule.
- Label districts and sectors from the NSSO appendix codes, then run the z-test.

Choices and trade-offs are in [DECISIONS.md](DECISIONS.md).

## Run it yourself

You need the raw NSSO 68th round file (`NSSO68.csv`), which is not in this repo. The cleaned result the script produces is [chhattisgarh_consumption_subset.csv](chhattisgarh_consumption_subset.csv).

```powershell
Rscript packages.R
Rscript consumption_analysis.R
```

Python version:

```powershell
pip install -r requirements.txt
jupyter notebook consumption_analysis.ipynb
```

Both read `NSSO68.csv` after a `setwd` / `os.chdir` line at the top: point it at the folder holding your copy. The write-up is in [project_report.pdf](project_report.pdf).

## Where it's going

- Run the same pipeline for any state code.
- Load district names from the official appendix instead of a hand-typed map.
- Compare several survey rounds to see if the gap is closing.

---

Small survey, big question: who is the "average" household, really?
