# Security

## Secret Handling
- `OPENAI_API_KEY`, `STRIPE_SECRET_KEY`, `SUPABASE_SERVICE_ROLE_KEY` — server-side env vars only, never referenced in any client component or exposed via `/api` responses
- Stripe webhook validated with `STRIPE_WEBHOOK_SECRET` on every call
- Supabase anon key used in client; service role key only in server API routes

## Permission Model
- **v1 (demo):** Permissive RLS — all tables readable/writable by anyone (demo mode)
- **Lock-down sprint:** RLS policies replaced with `auth.uid() = user_id`; agents inherit the calling user's session — no elevated service-role calls from client
- Paid report gating: server checks `payment_status = 'paid'` before returning full report data; gating is server-side, not CSS-only

## Approved Tools Rule
Agents may only call the named tools listed in `AGENTIC_LAYER.md`. No `run_any`, `exec`, or dynamic tool construction. Every tool call is logged in `audit_logs` before execution.

## Audit Principle
Every state-changing action (AI generation, field override, payment, deletion) writes to `audit_logs` with `entity_type`, `entity_id`, `action`, `old_value`, `new_value`, `risk_level`, and `ip_address`. Logs are append-only; no delete policy on `audit_logs` table.
