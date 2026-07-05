# PRD — Property Investor Due Diligence Tool

## Problem
Property investors manually research transacted prices, market rents, supply/demand, and loan coverage across scattered sources. This takes days and misses key signals like co-living demand and exit timing.

## Target User
Individual property investors evaluating whether to buy a specific unit or development.

## Core Objects
- **Property** — the unit under analysis (address, type, offered price, floor area)
- **Due Diligence Report** — the full analysis output tied to a property
- **Comparables** — recent transacted prices for similar units
- **Rental Data** — market rents by furnishing type + room-rental rates
- **Supply & Demand** — units for sale/rent, competing developments, demand score

## MVP Must-Haves
- [ ] Enter a property address + offered price → generate a full due-diligence report
- [ ] Report covers: transacted price, offered price gap (undervalue %), market rents (bare/partial/full), DSCR (loan coverage), supply count, demand score, co-living suitability + demand, exit strategy options
- [ ] Every AI-generated field shows value, source, confidence score, and review status
- [ ] Rule-based deal score (0–100) combining undervalue %, gross yield %, and DSCR
- [ ] Free tier: summary score only; paid tier: full report (Stripe checkout)
- [ ] Demo reports viewable without login

## Non-Goals (v1)
- Portfolio tracker across multiple properties
- Automated listing alerts
- PDF export
- Team/multi-user sharing
- Live API integrations with government registries

## Success Criteria
An investor enters a condominium address and offered price, pays via Stripe, and within 2 minutes receives a structured report showing the transacted price gap, gross yield, DSCR, co-living demand score, and a recommended exit strategy — all with cited sources and confidence levels.
