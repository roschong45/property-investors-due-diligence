# Test Plan

## Core Success Scenario — End-to-End
1. Visit `/reports` (no login) → see 3 demo property cards with deal scores
2. Click a demo report → full report page loads with comparables, rents, supply/demand, co-living, exit strategy
3. Navigate to `/reports/new` → fill in address, development name, offered price, floor area → submit
4. Within 2 minutes, redirected to new report page → deal score, undervalue %, gross yield %, DSCR, AI sections visible
5. Full sections show locked overlay (payment_status = unpaid)
6. Click "Unlock Full Report" → Stripe Checkout opens in test mode → complete test payment
7. Return to report → all sections unlocked → confirm DB `payment_status = 'paid'`
8. Edit an AI-generated comparable price → confirm override saved and audit_logs entry created

## Empty State Tests
- `/reports` with no rows in DB → shows "No analyses yet — start your first" CTA
- Submit form with missing required field → inline validation error, no API call

## Error State Tests
- OpenAI API timeout → report created with `report_status = 'error'`; UI shows "Analysis failed — retry" button
- Stripe webhook with invalid signature → 400 returned, no DB write, audit entry logged
- Visiting `/reports/[non-existent-id]` → 404 page

## Permission Tests (post Sprint 4)
- User A cannot fetch User B's report via direct URL → 403 / empty result
- Demo rows remain accessible to unauthenticated visitors via demo account seed

## AI Field Confidence Tests
- Any field with `confidence < 0.70` → displayed with amber warning badge
- Manually overridden field → `review_status` set to `'reviewed'`, badge turns green
