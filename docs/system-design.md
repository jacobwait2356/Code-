# System Design: 360 Coatings Quoting + Job Costing

## 1) Module Map

1. Customer & Job Intake
2. Process Builder
3. Pricing Engine
4. Quote Output (customer-safe)
5. Actual Job Logging
6. Reporting & Analytics
7. Administration (settings/libraries/templates)

## 2) Intake Model

Capture enough context to avoid under-quoting:

- Customer identity + contact
- Part category, quantity, size class, complexity
- Substrate and existing coating condition
- Cosmetic requirement + masking level
- Turnaround target
- Disassembly/reassembly needs
- Rework likelihood and special notes

## 3) Process Builder

Use guided stages (toggle + default minutes + manual override):

- Inspection/admin
- Degrease/clean
- Outgas/bake
- Blast
- Strip
- Hand prep
- Pretreat
- Mask/plug
- Primer
- Base coat
- Clear/topcoat
- Cure cycle
- Cool-down/de-mask
- Final QC
- Packaging

### Process Suggestion Rules (examples)

- Mild steel + rusty + outdoor critical -> clean, blast, pretreat, primer, topcoat
- Cast aluminum + previously coated -> strip, rinse/dry, blast, outgas, coat
- Dirty customer parts -> mandatory cleaning stage before blast
- Rework path -> strip, clean, reblast, recure

## 4) Pricing Engine Buckets

A. Shop minimum

B. Labor by stage

- `Stage Labor Cost = (Minutes / 60) * Labor Rate`

C. Materials

- Powder, primer, clear, chemicals, media, masking, packaging
- `Powder Cost = Pounds Used * Cost Per Pound * Waste Factor`

D. Complexity/risk modifiers

- Prefer adding labor minutes vs broad percentage multipliers.

E. Batch/oven utilization

- `Batch Cost = Required Cure Batches * Batch Overhead Rate`

F. Overhead + margin policy

- Margin-based pricing recommended for disciplined profitability.

## 5) Quote Flow

1. Create quote header
2. Capture intake
3. Suggest process path
4. Adjust stage details
5. Select coating stack
6. Compute costs + margin
7. Enforce shop minimum
8. Round to pricing increment
9. Generate customer quote
10. Convert accepted quote to job
11. Require actuals before closure
12. Feed actuals into estimation defaults

## 6) Customer Output Policy

### Show externally

- Quote number/date
- Job description/part groups
- Finish summary
- Lead time
- Terms
- Total or line totals

### Keep internal

- Stage-level labor assumptions
- Margin model
- Batch overhead logic
- Material assumptions
- Rework and risk scoring

## 7) Operational Guardrails

- Manual override requires note
- Heavy masking adds labor time
- Multi-stage coat systems split into separate labor and cure events
- Strip/rework is billable unless warranty
- Mixed cure schedules force batch review
- Job closure blocked unless actuals are entered
