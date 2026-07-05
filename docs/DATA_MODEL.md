# Data Model

## properties
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | owner (populated at lock-down sprint) |
| name | text | friendly label |
| address | text | full address |
| development_name | text | |
| property_type | text | Condo / Serviced Apt / SOHO / Landed |
| total_units_in_development | integer | |
| floor_area_sqft | numeric | |
| offered_price | numeric | asking price being evaluated |
| asking_price_per_sqft | numeric | derived |
| status | text | pending / analysing / analysed |

## due_diligence_reports
| Field | Type | Notes |
|---|---|---|
| property_id | uuid FK → properties | |
| payment_status | text | unpaid / paid |
| stripe_session_id | text | |
| deal_score | numeric | 0–100 rule-based composite |
| undervalue_pct | numeric | (transacted avg − offered) / transacted avg |
| gross_yield_pct | numeric | annual rent / offered price |
| dscr | numeric | monthly rent / loan instalment |
| co_living_suitable | boolean | AI field |
| co_living_demand_score | numeric | AI — + source + confidence + review_status |
| exit_strategy | text | AI — + source + confidence + review_status |
| refurb_uplift_estimate | numeric | AI — + source + confidence + review_status |

## comparables
Transacted sales: `transacted_price`, `transacted_price_per_sqft`, `transaction_date`, `floor_area_sqft`, `unit_level` — all AI-generated → `+ source + confidence + review_status`.

## rental_data
`furnishing_type` (bare/partial/fully_furnished), `monthly_rent`, `room_rental_per_room`, `occupancy_rate_pct`, `loan_instalment_estimate`, `loan_coverage_sufficient` — rent fields AI → + source + confidence + review_status.

## supply_demand
`units_for_sale`, `units_for_rent`, `competing_developments`, `demand_score`, `absorption_rate_months`, `vacancy_rate_pct` — demand_score AI → + source + confidence + review_status.

## audit_logs
`entity_type`, `entity_id`, `action`, `old_value (jsonb)`, `new_value (jsonb)`, `risk_level`, `approved_by`, `ip_address`.

## RLS
v1: permissive read + write for demo. Lock-down sprint: `auth.uid() = user_id` on all tables.
