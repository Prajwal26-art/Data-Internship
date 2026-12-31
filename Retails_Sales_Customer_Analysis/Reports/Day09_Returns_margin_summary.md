**# Day 09: Returns, Delivery \& Margin Bleed Analysis**



\## Objective

Identify root causes behind returns, shipping/delivery friction, and negative-profit orders in `retail\_analytics\_db.retail\_sales`.



\## Deliverables

\- `SQL/Day09\_Returns\_Margin\_DeepDive.sql`

\- `Reports/Day09\_Returns\_Margin\_Summary.md`



\## Key Findings

\- \*\*Highest Return Category:\*\* Add category, return\_rate\_pct, and returned\_sales\_value

\- \*\*Top Return Reason:\*\* Add most frequent ReturnReason

\- \*\*Delivery Delay Impact:\*\* Compare 0-2 days vs 6+ days return\_rate\_pct

\- \*\*Biggest Margin Bleed:\*\* Add ProductCategory + discount\_tier with largest loss\_amount.



\## High-Risk Loss Orders (Top 5 Sample from Query 5)

\- `ORD0003572` (South | Clothing – Mixer | 25% discount): -₹12,887.89 profit (Not returned)

\- `ORD0006191` (North | Electronics – Chair | 25% discount): -₹12,311.84 profit (Not returned)

\- `ORD0000914` (East | Furniture – Chair | 25% discount): -₹12,075.41 profit (Not returned)

\- `ORD0000125` (West | Furniture – Chair | 20% discount): -₹11,144.58 profit (Not returned)

\- `ORD0004687` (West | Furniture – Mixer | 25% discount): -₹10,705.39 profit (Not returned)



\*\*Key Takeaway:\*\* The steepest losses are driven by \*\*20–25% discounting\*\* pushing `SalesAmount` below `CostAmount`, even when orders are \*\*not returned\*\*.



