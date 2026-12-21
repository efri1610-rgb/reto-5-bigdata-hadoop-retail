#!/usr/bin/env python3
import sys, csv

reader = csv.reader(sys.stdin)
for row in reader:
    if len(row) < 8 or row[0] == 'InvoiceNo':
        continue
    try:
        qty = int(float(row[3]))
        price = float(row[5])
        country = row[7].strip()
        if qty > 0 and price > 0 and country:
            print(f"{country}\t{qty * price:.4f}")
    except ValueError:
        continue
