# Intelligence Layer

## Messy Input
User provides: address, development name, offered price, floor area. No structured data.

## Auto-Structured Schema (AI output per report)
```json
{
  "comparables": [
    {"transacted_price": 510000, "price_per_sqft": 537, "date": "2024-09", "source": "JPPH", "confidence": 0.90}
  ],
  "rental_data": {
    "bare": {"monthly_rent": 1700, "source": "iProperty", "confidence": 0.80},
    "fully_furnished": {"monthly_rent": 2300, "source": "Mudah", "confidence": 0.82},
    "room_rental_per_room": {"value": 750, "source": "FB groups", "confidence": 0.75}
  },
  "supply_demand": {
    "units_for_sale": 18, "units_for_rent": 9,
    "demand_score": 74, "source": "listing aggregation", "confidence": 0.78
  },
  "co_living": {
    "suitable": true, "demand_score": 72,
    "source": "co-living platform scan", "confidence": 0.80
  },
  "exit_strategy": {
    "recommendation": "Hold and rent; sell post-MRT completion 2027",
    "source": "infrastructure pipeline data", "confidence": 0.75
  }
}
```

## Events to Track
- Report generated, AI field overridden, payment completed, report shared

## Scoring Rules (rule-based, no ML needed in v1)
| Signal | Weight |
|---|---|
| undervalue_pct > 10% | +30 pts |
| gross_yield_pct > 5% | +25 pts |
| DSCR > 1.1 | +20 pts |
| demand_score > 70 | +15 pts |
| co_living_suitable = true | +10 pts |

**Deal score = sum of earned points (max 100)**

## v1 vs Later
- **v1:** OpenAI prompt → JSON → stored fields; rule-based score
- **Later:** fine-tuned retrieval from real transaction APIs; ML-based score calibration; alert engine
