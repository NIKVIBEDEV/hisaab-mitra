import unittest
from decimal import Decimal
from invoice import invoice_total

class InvoiceTests(unittest.TestCase):
    def test_basic(self):
        self.assertEqual(invoice_total("100.00", 2, "18")["total"], Decimal("236.00"))
    def test_rounding(self):
        self.assertEqual(invoice_total("0.05", 1, "10")["tax"], Decimal("0.01"))
    def test_zero_tax(self):
        self.assertEqual(invoice_total("10", 3)["total"], Decimal("30.00"))
    def test_invalid(self):
        for price, qty, rate in [("-1", 1, "0"), ("1", 0, "0"), ("1", 1, "101"), ("NaN", 1, "0"), ("abc", 1, "0"), ("1", 1, "oops"), (1.2, 1, "0")]:
            with self.assertRaises(ValueError):
                invoice_total(price, qty, rate)

if __name__ == "__main__":
    unittest.main()
