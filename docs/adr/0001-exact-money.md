# ADR 001 — Exact monetary arithmetic

**Status:** Accepted for this educational reference.

## Context

Floating-point rounding can produce inconsistent invoice totals. A stable reference needs explicit monetary representation and line-level rounding rules.

## Decision

Use Python Decimal with ROUND_HALF_UP for non-negative values and PostgreSQL numeric columns with matching two-decimal rounding. Keep the invoice number unique and enforce positive quantities and bounded tax rates.

## Consequences

The reference is deterministic for its supported inputs. This does not address all GST rounding rules, discounts, credit notes, multi-rate taxes, audit snapshots, or tenant isolation. Production adoption requires separate compliance and security review.

## Verification

Python unit tests and disposable PostgreSQL fixtures are maintained independently. Never execute the demonstration schema against a production database.
