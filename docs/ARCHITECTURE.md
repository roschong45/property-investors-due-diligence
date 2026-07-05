# Architecture

## Stack
- **Frontend:** Next.js 14 (App Router) on Vercel
- **Database + Auth:** Supabase (Postgres + RLS + Auth)
- **Payments:** Stripe Checkout + Webhooks
- **AI Research:** OpenAI GPT-4o via server-side API route (secrets never in frontend)

## Now vs Later
**Now:** Property form → AI research pipeline → structured report stored in DB → deal score displayed
**Later:** PDF export, portfolio view, automated listing alerts, registry API integrations

## Key User Action — Step-by-Step
1. User fills in property address, development name, offered price, floor area
2. Form POSTs to `/api/analyse` (server-side, authenticated)
3. Server creates a `properties` row, then calls OpenAI to research comparables, rents, supply/demand, co-living, exit strategy
4. Each AI result stored with `value`, `source`, `confidence`, `review_status` in respective tables
5. Rule engine calculates `deal_score`, `undervalue_pct`, `gross_yield_pct`, `dscr` and writes to `due_diligence_reports`
6. Report page renders immediately from DB — no waiting on AI on page load
7. Locked sections prompt Stripe Checkout; webhook sets `payment_status = 'paid'` and reloads

## Layer Plan
1. **Data first** — tables, seed data, RLS policies
2. **App logic** — form → API route → DB writes → rule-based scoring
3. **Smart features** — OpenAI research layer sits on top; core deal score runs without it

## Core Without AI
If AI is disabled, the report shows blank AI fields with `review_status = 'manual_needed'`; the rule-based deal score still calculates from any manually entered comparables and rental data.
