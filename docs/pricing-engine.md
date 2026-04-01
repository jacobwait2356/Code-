# Pricing Engine Specification

## Inputs

- `shop_minimum`
- `labor_rate`
- `target_margin` (e.g., 0.45)
- `overhead_allocation`
- `consumables_fee` (or computed consumables)
- Stage estimates (minutes per stage)
- Material estimates (powder/primer/clear/chemicals/media/masking/packaging)
- Batch estimates (`required_batches`, `batch_overhead_rate`)
- Complexity adders (prefer minute-based)

## Core Equations

1. `labor_cost = Σ((stage_minutes + complexity_minutes) / 60 * labor_rate)`
2. `materials_cost = powder + primer + clear + chemistry + media + masking + packaging`
3. `batch_cost = required_batches * batch_overhead_rate`
4. `direct_cost = labor_cost + materials_cost + consumables_fee + batch_cost + overhead_allocation`
5. `margin_price = direct_cost / (1 - target_margin)`
6. `final_quote = max(shop_minimum, margin_price)`
7. `final_quote_rounded = round_to_increment(final_quote, pricing_increment)`

## Example (illustrative)

- Labor cost: $240
- Materials: $85
- Consumables: $20
- Batch: $40
- Overhead allocation: $35
- Total direct cost: $420
- Target margin: 45%

`Sell Price = 420 / (1 - 0.45) = 420 / 0.55 = 763.64`

If shop minimum is $150, final (before rounding) remains $763.64.

## Default Recommendation Values (starting points)

- Shop minimum: $150
- Pricing increment: $5
- Standard labor rate: configured per shop economics
- Powder waste factor: default 1.20 (job-adjustable)
- Batch rate: set from real oven/rack economics

## Feedback Loop

Persist estimated and actual stage minutes, materials, and batch count.

Use periodic recalibration:

- Median estimate error by part category
- Median error by substrate + condition
- Defect/rework impact by finish tier
- Margin variance by job type and customer segment
