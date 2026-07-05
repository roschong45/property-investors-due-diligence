# Agentic Layer

## Risk Levels & Actions

### Low Risk — Auto-execute (no approval needed)
- Generate AI research fields on form submit (`generate_market_research`)
- Calculate deal score from stored fields (`calculate_deal_score`)
- Tag co-living suitability from floor plan + area data (`tag_co_living`)

### Medium Risk — Show draft, user confirms
- Override an AI-generated field with a manual value (`override_ai_field`) — logged with old + new value
- Mark a comparable as unreliable and exclude from average (`exclude_comparable`)

### High Risk — Explicit approval required
- Initiate Stripe Checkout session (`create_payment_session`) — user must click Pay
- Trigger report re-analysis (overwrites existing AI fields) (`reanalyse_report`)

### Critical — Human only
- Issue a refund (`stripe_refund`) — support team action only
- Delete a property + report (`delete_property`) — permanent, requires confirmation modal + audit entry

## Named Tools
`generate_market_research`, `calculate_deal_score`, `tag_co_living`, `override_ai_field`, `exclude_comparable`, `create_payment_session`, `reanalyse_report`

## Audit Log Fields
`entity_type`, `entity_id`, `action`, `old_value`, `new_value`, `risk_level`, `approved_by`, `ip_address`, `created_at`

## v1 vs Later
- **v1:** Low + High risk actions live; medium overrides logged
- **Later:** Autonomous listing monitor that flags deals; scheduled re-analysis on price change
