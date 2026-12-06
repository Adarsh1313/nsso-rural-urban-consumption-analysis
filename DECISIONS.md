# Decisions

## Data
- **NSSO 68th round, one state (code 22)** over the whole country, because the question is about one place and 384 columns is already a lot.
- **A small set of food variables** over every column, so the consumption index stays easy to explain.
- **Mean fill for missing meal counts** over dropping rows, because only a few dozen rows were affected (32 in the notebook).

## Cleaning
- **IQR rule (1.5 x IQR) over keeping everything**, because rice and chicken have heavy right tails that distort totals.
- **Trim only the heaviest columns** (rice value, chicken quantity) over trimming every column, to keep as many households as possible.
- **District and sector codes mapped from the NSSO appendix** over raw numbers, so tables are readable.

## Testing
- **Two-sample z-test over a t-test**, because both groups are large (1,329 and 655 households).
- **Report the result with sample spreads too**, because the R script fixes the population spreads by hand (2.56 and 2.34), which makes z look larger than the sample alone supports.
- **Compare means and medians**, because the means differ but the medians do not.

## Tooling
- **Same analysis in R and Python** over one language, so either can be re-run and cross-checked.
- **Cleaned CSV kept in the repo** over only the code, because the raw survey file is too large to ship.
