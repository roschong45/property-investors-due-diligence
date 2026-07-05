create table if not exists properties (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  name text not null,
  address text not null,
  development_name text,
  property_type text,
  total_units_in_development integer,
  floor_area_sqft numeric,
  offered_price numeric,
  asking_price_per_sqft numeric,
  status text default 'pending'
);
alter table properties enable row level security;
drop policy if exists "properties_v1_read" on properties;
create policy "properties_v1_read" on properties for select using (true);
drop policy if exists "properties_v1_write" on properties;
create policy "properties_v1_write" on properties for all using (true) with check (true);

create table if not exists due_diligence_reports (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  property_id uuid references properties(id) on delete cascade,
  payment_status text default 'unpaid',
  stripe_session_id text,
  deal_score numeric,
  undervalue_pct numeric,
  gross_yield_pct numeric,
  dscr numeric,
  co_living_suitable boolean,
  co_living_demand_score numeric,
  co_living_demand_source text,
  co_living_demand_confidence numeric,
  co_living_demand_review_status text default 'unreviewed',
  exit_strategy text,
  exit_strategy_source text,
  exit_strategy_confidence numeric,
  exit_strategy_review_status text default 'unreviewed',
  refurb_uplift_estimate numeric,
  refurb_uplift_source text,
  refurb_uplift_confidence numeric,
  refurb_uplift_review_status text default 'unreviewed',
  summary_notes text,
  report_status text default 'draft'
);
alter table due_diligence_reports enable row level security;
drop policy if exists "due_diligence_reports_v1_read" on due_diligence_reports;
create policy "due_diligence_reports_v1_read" on due_diligence_reports for select using (true);
drop policy if exists "due_diligence_reports_v1_write" on due_diligence_reports;
create policy "due_diligence_reports_v1_write" on due_diligence_reports for all using (true) with check (true);

create table if not exists comparables (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  property_id uuid references properties(id) on delete cascade,
  transaction_date date,
  transacted_price numeric,
  transacted_price_per_sqft numeric,
  floor_area_sqft numeric,
  unit_level text,
  source text,
  confidence numeric,
  review_status text default 'unreviewed'
);
alter table comparables enable row level security;
drop policy if exists "comparables_v1_read" on comparables;
create policy "comparables_v1_read" on comparables for select using (true);
drop policy if exists "comparables_v1_write" on comparables;
create policy "comparables_v1_write" on comparables for all using (true) with check (true);

create table if not exists rental_data (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  property_id uuid references properties(id) on delete cascade,
  furnishing_type text,
  monthly_rent numeric,
  monthly_rent_source text,
  monthly_rent_confidence numeric,
  monthly_rent_review_status text default 'unreviewed',
  room_rental_per_room numeric,
  room_rental_source text,
  room_rental_confidence numeric,
  room_rental_review_status text default 'unreviewed',
  occupancy_rate_pct numeric,
  loan_instalment_estimate numeric,
  loan_coverage_sufficient boolean
);
alter table rental_data enable row level security;
drop policy if exists "rental_data_v1_read" on rental_data;
create policy "rental_data_v1_read" on rental_data for select using (true);
drop policy if exists "rental_data_v1_write" on rental_data;
create policy "rental_data_v1_write" on rental_data for all using (true) with check (true);

create table if not exists supply_demand (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  property_id uuid references properties(id) on delete cascade,
  units_for_sale integer,
  units_for_rent integer,
  competing_developments integer,
  demand_score numeric,
  demand_score_source text,
  demand_score_confidence numeric,
  demand_score_review_status text default 'unreviewed',
  absorption_rate_months numeric,
  vacancy_rate_pct numeric
);
alter table supply_demand enable row level security;
drop policy if exists "supply_demand_v1_read" on supply_demand;
create policy "supply_demand_v1_read" on supply_demand for select using (true);
drop policy if exists "supply_demand_v1_write" on supply_demand;
create policy "supply_demand_v1_write" on supply_demand for all using (true) with check (true);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  created_at timestamptz not null default now(),
  entity_type text,
  entity_id uuid,
  action text,
  old_value jsonb,
  new_value jsonb,
  risk_level text,
  approved_by uuid,
  ip_address text
);
alter table audit_logs enable row level security;
drop policy if exists "audit_logs_v1_read" on audit_logs;
create policy "audit_logs_v1_read" on audit_logs for select using (true);
drop policy if exists "audit_logs_v1_write" on audit_logs;
create policy "audit_logs_v1_write" on audit_logs for all using (true) with check (true);

insert into properties (id, name, address, development_name, property_type, total_units_in_development, floor_area_sqft, offered_price, asking_price_per_sqft, status) values
  ('a1b2c3d4-0001-0001-0001-000000000001', 'Tropicana Aman Unit 12-05', 'Kota Kemuning, Shah Alam, Selangor', 'Tropicana Aman', 'Condominium', 420, 950, 480000, 505, 'analysed'),
  ('a1b2c3d4-0002-0002-0002-000000000002', 'Residensi Sefina TTDI 8-12', 'Taman Tun Dr Ismail, Kuala Lumpur', 'Residensi Sefina', 'Serviced Apartment', 312, 750, 620000, 827, 'analysed'),
  ('a1b2c3d4-0003-0003-0003-000000000003', 'Setia Sky Residences 22-08', 'KLCC, Kuala Lumpur', 'Setia Sky Residences', 'SOHO', 680, 560, 390000, 696, 'analysed');

insert into due_diligence_reports (property_id, payment_status, deal_score, undervalue_pct, gross_yield_pct, dscr, co_living_suitable, co_living_demand_score, co_living_demand_source, co_living_demand_confidence, co_living_demand_review_status, exit_strategy, exit_strategy_source, exit_strategy_confidence, exit_strategy_review_status, refurb_uplift_estimate, refurb_uplift_source, refurb_uplift_confidence, refurb_uplift_review_status, report_status) values
  ('a1b2c3d4-0001-0001-0001-000000000001', 'paid', 78, 12.5, 5.8, 1.15, true, 72, 'AI market scan – Mudah/Facebook listings', 0.80, 'unreviewed', 'Hold and rent; sell after MRT line completion in 2027', 'AI analysis – transport infrastructure data', 0.75, 'unreviewed', 55000, 'AI estimate – contractor cost benchmarks', 0.70, 'unreviewed', 'complete'),
  ('a1b2c3d4-0002-0002-0002-000000000002', 'paid', 61, 5.2, 4.9, 1.03, false, 38, 'AI market scan – co-living platform listings', 0.72, 'unreviewed', 'Flip after refurbishment; target owner-occupier market', 'AI analysis – recent sub-sale transactions', 0.68, 'unreviewed', 40000, 'AI estimate – contractor cost benchmarks', 0.65, 'unreviewed', 'complete'),
  ('a1b2c3d4-0003-0003-0003-000000000003', 'unpaid', 85, 18.0, 7.2, 1.32, true, 88, 'AI market scan – Airbnb/rental platform data', 0.85, 'unreviewed', 'Short-term rental (Airbnb/Agoda); exit via en-bloc or sub-sale in 3 yrs', 'AI analysis – STR occupancy data KLCC zone', 0.82, 'unreviewed', 30000, 'AI estimate – SOHO refurb benchmarks', 0.78, 'unreviewed', 'complete');

insert into comparables (property_id, transaction_date, transacted_price, transacted_price_per_sqft, floor_area_sqft, unit_level, source, confidence, review_status) values
  ('a1b2c3d4-0001-0001-0001-000000000001', '2024-09-15', 510000, 537, 950, 'Mid', 'JPPH Transacted Data', 0.90, 'unreviewed'),
  ('a1b2c3d4-0001-0001-0001-000000000001', '2024-06-02', 498000, 524, 950, 'Low', 'JPPH Transacted Data', 0.90, 'unreviewed'),
  ('a1b2c3d4-0002-0002-0002-000000000002', '2024-11-20', 645000, 860, 750, 'High', 'JPPH Transacted Data', 0.88, 'unreviewed'),
  ('a1b2c3d4-0003-0003-0003-000000000003', '2024-10-08', 460000, 821, 560, 'High', 'JPPH Transacted Data', 0.85, 'unreviewed');

insert into rental_data (property_id, furnishing_type, monthly_rent, monthly_rent_source, monthly_rent_confidence, monthly_rent_review_status, room_rental_per_room, room_rental_source, room_rental_confidence, room_rental_review_status, occupancy_rate_pct, loan_instalment_estimate, loan_coverage_sufficient) values
  ('a1b2c3d4-0001-0001-0001-000000000001', 'fully_furnished', 2300, 'AI scan – iProperty/Mudah listings', 0.82, 'unreviewed', 750, 'AI scan – Facebook room rental groups', 0.75, 'unreviewed', 88, 1980, true),
  ('a1b2c3d4-0001-0001-0001-000000000001', 'bare', 1700, 'AI scan – iProperty/Mudah listings', 0.80, 'unreviewed', null, null, null, 'unreviewed', 82, 1980, false),
  ('a1b2c3d4-0002-0002-0002-000000000002', 'fully_furnished', 2600, 'AI scan – iProperty/PropertyGuru listings', 0.78, 'unreviewed', null, null, null, 'unreviewed', 85, 2520, true),
  ('a1b2c3d4-0003-0003-0003-000000000003', 'fully_furnished', 2800, 'AI scan – Airbnb/Agoda avg nightly x occupancy', 0.83, 'unreviewed', 900, 'AI scan – co-living platforms', 0.80, 'unreviewed', 91, 1590, true);

insert into supply_demand (property_id, units_for_sale, units_for_rent, competing_developments, demand_score, demand_score_source, demand_score_confidence, demand_score_review_status, absorption_rate_months, vacancy_rate_pct) values
  ('a1b2c3d4-0001-0001-0001-000000000001', 18, 9, 4, 74, 'AI scan – listing platform aggregation', 0.78, 'unreviewed', 3.2, 8.5),
  ('a1b2c3d4-0002-0002-0002-000000000002', 31, 14, 7, 55, 'AI scan – listing platform aggregation', 0.72, 'unreviewed', 5.1, 14.2),
  ('a1b2c3d4-0003-0003-0003-000000000003', 22, 41, 12, 88, 'AI scan – STR & long-let listing aggregation', 0.84, 'unreviewed', 1.8, 5.1);