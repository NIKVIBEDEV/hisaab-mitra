# Hisaab Mitra — Billing software portfolio

[![Reference tests](https://github.com/NIKVIBEDEV/hisaab-mitra/actions/workflows/tests.yml/badge.svg)](https://github.com/NIKVIBEDEV/hisaab-mitra/actions/workflows/tests.yml)


**Status:** Product initiative. This document describes the intended product architecture and does not claim production readiness.

## Product goal

Simplify GST invoicing and recurring business billing tasks through a web and Android-accessible product with configurable invoice templates.

## Engineering design

- Separate customer, invoice, and line-item data.
- Represent monetary values using integer minor units or exact decimal arithmetic.
- Preserve invoice numbering and historical invoice snapshots.
- Validate tax configuration against applicable GST requirements before issuing invoices.
- Keep template rendering separate from the billing calculation layer.

```mermaid
flowchart LR
  A[Invoice editor] --> B[Validation]
  B --> C[Calculation engine]
  C --> D[Invoice records]
  D --> E[Template renderer]
  E --> F[Document output]
```

## QA priorities

Rounding, discounts, tax totals, duplicate invoice numbers, access controls, and consistent document output. These are proposed validation targets, not verified test results.

[Back to portfolio](https://github.com/NIKVIBEDEV)


## Reference implementation

This repository includes an AI-assisted illustrative invoice arithmetic example, separate from the actual product. Tax configuration and compliance must be independently validated.

Run: `python -m unittest -v`.

## Database engineering reference

[PostgreSQL schema](db/schema.sql) · [SQL regression fixture](db/test_schema.sql) · [Architecture decision record](docs/adr/0001-exact-money.md)

[![Database checks](https://github.com/NIKVIBEDEV/hisaab-mitra/actions/workflows/database.yml/badge.svg)](https://github.com/NIKVIBEDEV/hisaab-mitra/actions/workflows/database.yml)

The database CI uses a disposable PostgreSQL container, not live customer infrastructure. This is an illustrative schema, not a GST-compliant production database.
