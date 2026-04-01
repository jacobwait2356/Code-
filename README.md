# 360 Coatings Internal Quoting System

This repository defines an implementation-ready blueprint for a **private internal quoting and job-costing system** for 360 Coatings.

## Objectives

1. Produce fast, repeatable quotes.
2. Capture real cost drivers (labor, prep, complexity, batching).
3. Track estimate-vs-actual performance and continuously improve pricing.
4. Generate clean customer-facing quotes while keeping internal logic private.

## Core Principles

- **Labor-first estimating** (primary driver)
- **Material costing** (secondary driver)
- **Complexity/risk adders** (explicit, mostly time-based)
- **Always-on actuals feedback loop**

## MVP Scope (Phase 1)

- Customer records
- Quote number generation
- Multi-line quote builder
- Process-stage labor builder
- Powder/material library
- Consumables + overhead settings
- Batch/cure count logic
- Margin calculator
- PDF quote output
- Actual job completion entry
- Estimate-vs-actual reporting

## Technical Stack

- Frontend: Next.js (React)
- Backend/API: Next.js server routes or Supabase edge functions
- Database: PostgreSQL (schema included in `docs/schema.sql`)
- Auth: private login only
- Storage: quote PDFs + attachments

## Pricing Formula

```text
Final Quote = Max(
  Shop Minimum,
  (
    Labor
    + Materials
    + Consumables
    + Batch Cost
    + Risk/Complexity Adders
    + Overhead Allocation
  ) / (1 - Target Margin)
)
```

## Rule Engine Design

- System suggests process path from substrate + condition + finish requirements.
- Estimator can override stage defaults (minutes/material assumptions).
- Complexity is modeled mainly as **additional labor minutes**.
- Mixed cure schedules and multi-stage systems trigger additional batch logic.
- Manual price override requires a note for auditability.

## Documents

- `docs/system-design.md` — full module and workflow specification.
- `docs/schema.sql` — relational schema for MVP + production-level v2 needs.
- `docs/pricing-engine.md` — formulas, defaults, and example calculations.

## Suggested Build Order

1. Data model / migrations
2. Quote builder UI
3. Pricing engine service
4. PDF quote generation
5. Actuals capture
6. Reporting dashboard
7. Public request flow (later)
