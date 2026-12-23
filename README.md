# Cookie Cats A/B Test: Should the First Gate Move?

Analysis of a 90,189-player mobile game experiment that moved the first gate from level 30 to level 40, using SQL (DuckDB) and Python.

**Recommendation: keep the gate at level 30.** I found that moving it to level 40 lowered day-7 retention by 0.82 points overall, and nothing in the data suggests a benefit.

![Day-7 effect](images/day7_effect.png)

## Results

| Metric | Gate 30 | Gate 40 | Change (points) | 95% interval |
|---|---|---|---|---|
| Day-1 retention | 44.82% | 44.23% | -0.59 | -1.24 to 0.06 |
| Day-7 retention | 19.02% | 18.20% | -0.82 | -1.33 to -0.31 |
| Day-7, players who could have reached a gate | 43.40% | 42.43% | -0.97 | -2.02 to 0.08 |

## What the checks found

- **The groups are uneven.** 44,700 vs. 45,489 players (p = 0.009 against a planned 50/50 split, which the dataset doesn't state outright).
- **The extra players never saw a gate.** The surplus is entirely among players with fewer than 29 rounds, which is too few to reach level 30.
- **56% of the day-7 drop comes from those players,** so the gate can't have caused it. The 0.82-point drop overstates the gate's effect.

## Limitations

- The gate check was added after the group sizes looked wrong. It wasn't planned in advance.
- Rounds played stand in for level reached, because the data has no level column.
- There is no revenue data, so the effect on purchases is unknown.

## Files

- `ab_test_analysis.ipynb`: the full analysis
- `sql/`: the four queries
- `decision_memo.md`: one-page recommendation

## Run it

Download `cookie_cats.csv` from [Kaggle](https://www.kaggle.com/yufengsui/mobile-games-ab-testing) into `data/`, run `pip install duckdb pandas scipy statsmodels matplotlib ipykernel`, then run the notebook from top to bottom.