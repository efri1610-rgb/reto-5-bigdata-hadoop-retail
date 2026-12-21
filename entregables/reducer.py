#!/usr/bin/env python3
import sys

current_country = None
current_total = 0.0

for line in sys.stdin:
    parts = line.strip().split('\t')
    if len(parts) != 2:
        continue
    country, amount = parts[0], float(parts[1])
    if current_country == country:
        current_total += amount
    else:
        if current_country:
            print(f"{current_country}\t{current_total:.2f}")
        current_country = country
        current_total = amount

if current_country:
    print(f"{current_country}\t{current_total:.2f}")
