"""Illustrative invoice arithmetic; not tax advice or production billing code."""
from decimal import Decimal, InvalidOperation, ROUND_HALF_UP

CENT = Decimal("0.01")

def invoice_total(unit_price: str, quantity: int, tax_percent: str = "0"):
    if type(quantity) is not int or quantity <= 0:
        raise ValueError("Quantity must be a positive integer")
    if not isinstance(unit_price, str) or not isinstance(tax_percent, str):
        raise ValueError("Price and tax rate must be decimal strings")
    try:
        price, rate = Decimal(unit_price), Decimal(tax_percent)
    except InvalidOperation as exc:
        raise ValueError("Invalid decimal input") from exc
    if not price.is_finite() or not rate.is_finite() or price < 0 or not 0 <= rate <= 100:
        raise ValueError("Invalid price or rate")
    net = (price * quantity).quantize(CENT, rounding=ROUND_HALF_UP)
    tax = (net * rate / 100).quantize(CENT, rounding=ROUND_HALF_UP)
    return {"net": net, "tax": tax, "total": net + tax}
