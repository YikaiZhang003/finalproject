# finalproject

## Homicide and firearm mortality across U.S. states, 2017–2024

How far did mortality rates fall after the 2020–2022 increase? And did homicide and firearm mortality move together in the same states?

Both rates peaked in 2021 when averaged across the jurisdictions in each analysis. By 2023–2024, both averages had fallen but remained above their 2017–2019 levels. Among the 45 jurisdictions with complete records for both outcomes, the increase from baseline was larger for firearm mortality in 41.

![Both rates peaked in 2021, at 16.91 firearm deaths and 8.91 homicide deaths per 100,000, then declined through 2024.](man/figures/state-trends.png)

*The chart gives equal weight to the same 45 jurisdictions in both series. The separate firearm analysis includes all 50 states and D.C. Source: CDC National Center for Health Statistics.*

### Explore the results

1. [Homicide mortality](https://YikaiZhang003.github.io/finalproject/articles/homicide.html) examines where rates rose and how missing records in six states affect the comparison.
2. [Firearm mortality](https://YikaiZhang003.github.io/finalproject/articles/firearms.html) compares changes in the two rates. Use the state lookup to explore individual results.

### Data and methods

The analyses use annual age-adjusted rates per 100,000 from the CDC National Center for Health Statistics ([homicide](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html) and [firearm deaths](https://www.cdc.gov/nchs/state-stats/deaths/firearms.html)). Each state and Washington, D.C., receive equal weight. These averages describe jurisdictions, not the national population.

The [proposal](https://YikaiZhang003.github.io/finalproject/articles/proposal.html) describes the original plan. The [R functions](https://YikaiZhang003.github.io/finalproject/reference/mortality_summary.html) reproduce the period comparisons and maps using the data included in this package.
