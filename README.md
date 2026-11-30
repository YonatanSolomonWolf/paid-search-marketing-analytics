# Paid Search Marketing Analytics

## Project Overview

This portfolio project analyzes paid search advertising performance to identify inefficient spending and explore opportunities to improve return on ad spend (ROAS). The dataset covers five months (July–November) and 40 ad groups.

## Power BI Dashboard

![Power BI Dashboard](dashboard.png.png)

## Budget Optimization Simulation

![Budget Simulation](simulation.png.png)

## Tools and Methods

- **Excel:** Data preparation, PivotTables, KPI calculations, and what-if analysis.
- **SQL (SQLite):** Aggregations, filtering, CASE expressions, CTEs, and window functions for budget allocation analysis.
- **Power BI:** Power Query transformations, DAX measures, and an interactive dashboard with month, ad group, and device filters.

## Overall Performance

| KPI | Value |
|---|---:|
| Advertising spend | $635,372 |
| Revenue | $561,960 |
| Revenue minus ad spend | -$73,412 |
| ROAS | 0.884x |
| Clicks | 924,503 |
| Conversions | 95,996 |
| Conversion rate | 10.38% |
| Cost per acquisition | $6.62 |

## Key Findings

- October was the only month in which revenue exceeded advertising spend (ROAS: 1.013x).
- Desktop advertising had a higher ROAS than mobile (0.902x vs. 0.870x), despite higher click and acquisition costs. Higher conversion rates and revenue per conversion helped explain this difference.
- Ad groups labeled 1:1 had the highest overall ROAS (0.895x), followed by Exact (0.886x) and Phrase (0.812x). The precise meaning of the 1:1 label was not documented in the materials used for this analysis.
- No ad group with more than $1,000 in historical advertising spend generated revenue above its advertising costs, according to the Excel analysis. Groups with very high ROAS had limited historical spending.

## What-if Analysis

The following scenarios use the same total advertising spend of $635,372 and compare hypothetical outcomes against the historical baseline.

| Scenario | Revenue minus ad spend | ROAS |
|---|---:|---:|
| Baseline | -$73,412 | 0.884x |
| 10% CPC reduction | -$10,972 | 0.983x |
| 10% relative CVR improvement | -$17,216 | 0.973x |
| Combined improvement | $51,468 | 1.081x |
| $1,000 budget reallocation | -$72,705 | 0.886x |

The combined scenario implies a hypothetical improvement of $124,880 compared with the baseline. The reallocation scenario transfers $1,000 from Exact / Mobile / Sale to Exact / Desktop / Promo Code, assuming constant historical performance per dollar spent.

## Business Recommendations

1. Test ways to reduce CPC and improve CVR, using controlled experiments to measure the effects on ROAS.
2. Review low-performing ad groups and test small budget reallocations toward stronger groups, while monitoring incremental performance.
3. Investigate the drivers of desktop performance before making large device-level budget changes.
4. Evaluate high-ROAS groups with limited historical spending through small-scale tests before increasing their budgets substantially.

## Limitations

- Scenario results are hypothetical, not realized business improvements or guaranteed forecasts. They assume that the relevant performance metrics remain constant unless explicitly modified, that the full advertising budget can be spent, and that improvements do not introduce additional costs.
- Historical average ROAS may not remain constant as budgets change because of diminishing returns and changes in audience quality.
- Revenue minus advertising spend is not net business profit; other operating costs are not included.
- The analysis identifies associations, not causal effects. The scenario sizes differ and do not establish which intervention is most cost-effective.

## Data Source & License

Dataset: [Shopping Mall Paid Search Campaign Dataset](https://www.kaggle.com/datasets/marceaxl82/shopping-mall-paid-search-campaign-dataset)

Source: Kaggle

License: [CC0 1.0 Universal (Public Domain)](https://creativecommons.org/publicdomain/zero/1.0/)


## Project Note

This is a learning and portfolio project developed with AI-assisted guidance and iterative hands-on implementation in Excel, SQL, and Power BI.


