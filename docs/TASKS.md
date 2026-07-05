# Tasks & Sprints

## Sprint 1 — DB, Seed Data & Report Viewer
**Goal:** The app renders realistic demo reports without any login.

- [ ] Apply migration SQL to Supabase (properties, due_diligence_reports, comparables, rental_data, supply_demand, audit_logs)
- [ ] Seed 3 demo properties with full report data
- [ ] Build `/reports` page: card list of properties with deal score badge, property type, offered price
- [ ] Build `/reports/[id]` detail page: all report sections rendered from DB
- [ ] Empty state on `/reports` when no data
- [ ] Loading skeleton + error boundary on detail page

**Definition of Done:** Visiting `/reports` shows 3 seeded cards; clicking one shows the full report with all sections populated from DB. No login required.

---

## Sprint 2 — Core Analysis Engine ✅ v1 functional milestone
**Goal:** A user can submit a new property and get a real due-diligence report.

- [ ] Build "New Analysis" form at `/reports/new` (property fields + submit)
- [ ] `POST /api/analyse`: create `properties` row → call OpenAI research prompt → parse JSON → write comparables, rental_data, supply_demand rows
- [ ] Rule engine: calculate `deal_score`, `undervalue_pct`, `gross_yield_pct`, `dscr` → write to `due_diligence_reports`
- [ ] Redirect to `/reports/[id]` on completion
- [ ] Show confidence badges and source citations on every AI field
- [ ] Manual override: edit any AI field → `PATCH /api/reports/[id]/field` → log to audit_logs
- [ ] Verify all buttons write to DB and UI updates (no dead buttons)

**Definition of Done:** Submitting a real property address produces a complete, DB-persisted report with deal score and all AI sections visible within 2 minutes.

---

## Sprint 3 — Payments
**Goal:** Free tier shows summary; paid tier unlocks full report.

- [ ] Integrate Stripe Checkout (`create_payment_session` tool)
- [ ] Locked overlay on full report sections when `payment_status = 'unpaid'`
- [ ] `POST /api/webhooks/stripe`: on `checkout.session.completed` set `payment_status = 'paid'` + log audit entry
- [ ] Show deal score + co-living flag free; gate comparables, rental breakdown, exit strategy behind payment
- [ ] Test Stripe test-mode end-to-end

**Definition of Done:** A test Stripe payment unlocks the full report; webhook correctly updates DB; locked sections are server-gated (not just hidden by CSS).

---

## Sprint 4 — Auth & Lock-Down
**Goal:** Per-user data isolation; no cross-user leakage.

- [ ] Enable Supabase Auth (email/password + magic link)
- [ ] Sign-up / login pages; redirect anonymous users to sign-up on payment attempt only
- [ ] Replace permissive RLS with `auth.uid() = user_id` policies on all tables
- [ ] Backfill demo rows with a `demo_user` seed account
- [ ] Confirm no user A can read user B's reports

**Definition of Done:** Logged-in users see only their own reports; demo rows remain visible via demo account; RLS blocks cross-user queries.

---

## Sprint 5 — Refine & Export
**Goal:** Polish, comparables browser, PDF export.

- [ ] Refurbishment value uplift section with editable cost inputs
- [ ] Comparables table with filter by price range / date
- [ ] PDF/email export of full report
- [ ] Low-confidence AI field review queue (filter `review_status = 'unreviewed'` AND `confidence < 0.70`)
- [ ] End-to-end smoke test on production Supabase

**Definition of Done:** Investor can export a shareable PDF; low-confidence fields are flagged for manual review.

---

## Gantt
```
Sprint 1  |████░░░░░░░░░░░░░░░░|  DB + viewer
Sprint 2  |░░░░████░░░░░░░░░░░░|  Analysis engine  ← v1 functional
Sprint 3  |░░░░░░░░████░░░░░░░░|  Payments
Sprint 4  |░░░░░░░░░░░░████░░░░|  Auth lock-down
Sprint 5  |░░░░░░░░░░░░░░░░████|  Polish + export
```
