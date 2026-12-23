# Inventory Sell-Through and Size-Curve Planner

Merchandise planning analysis on simulated style-size inventory: sell-through, size-curve shape, weeks of supply and markdown-risk capital for buy and allocation decisions.

**Data:** labelled simulated data generated in `analysis.py` (seed 42); no real company or client data.

## Method
Generated 30 simulated styles across sizes 6-12 with a seeded size curve and style-level demand. Computed sell-through by size and style, weeks of supply and capital tied in sub-50% sell-through styles; SQL equivalent in `queries.sql`.

## Findings
- Overall sell-through 65.7% across 30 simulated styles; size 7 sells through best at 68.8% vs size 9 at 61.7%, so the buy curve is mis-weighted at the tails.
- 5 styles sit below 50% sell-through, tying up Rs 71.8 lakh in markdown-risk units.
- Weeks-of-supply flags where transfers or markdowns beat waiting for season end.

## Limitations
Simulated demand with no price elasticity, seasonality or store allocation; real planning needs sell-through by week, channel and store.

## How to run
```bash
pip install pandas numpy scipy
python3 analysis.py
```
Outputs are written to `outputs/` and source extracts to `data/`.

## Action and impact
Finding: 65.7% sell-through, size 9 weakest at 61.7%, Rs 71.8 lakh tied in 5 styles below 50%. Action: shift 10% of size 9-12 depth (4,148 units) to size 7 and cut weak-style buys 20%. Impact: about 174 extra units sold, sell-through 65.7% to 65.9%, and Rs 14.4 lakh capital released. Simulated data, projected.
