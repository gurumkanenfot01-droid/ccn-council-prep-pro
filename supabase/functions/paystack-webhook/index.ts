// Supabase Edge Function: paystack-webhook
//
// Paystack calls this URL directly, server-to-server, the moment a payment's
// final status is known — independent of whether the customer's browser is
// still open. This is the fix for bank transfer/USSD/direct-bank payments,
// which confirm asynchronously (often after the customer has already left
// the app), so the client-side verify-paystack-payment call never gets a
// chance to run. Card payments confirm instantly and are usually already
// covered by verify-paystack-payment, but this webhook covers them too as a
// safety net — the paystack_reference unique constraint makes writing the
// same transaction twice a harmless no-op.
//
// SECURITY: unlike the other two functions, this one is called by Paystack's
// servers with no Supabase user JWT at all, so it must be deployed with
// "Verify JWT" turned OFF in the Supabase Dashboard (Edge Functions ->
// paystack-webhook -> Settings). Authenticity is instead verified using
// Paystack's HMAC-SHA512 request signature below — never skip that check.
//
// Required secrets (already set for verify-paystack-payment, reused here):
//   PAYSTACK_SECRET_KEY      - Paystack secret key (sk_test_... or sk_live_...)
//   SUPABASE_URL              - auto-provided by Supabase
//   SUPABASE_SERVICE_ROLE_KEY - auto-provided by Supabase
//
// After deploying, set this URL as the Webhook URL in the Paystack
// Dashboard: Settings -> API Keys & Webhooks ->
//   https://<project-ref>.supabase.co/functions/v1/paystack-webhook

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import crypto from "node:crypto";

// Normal prices: 6 months = N4,000, 1 year = N8,000.
// Holiday offer until 1 Jan 2027 00:00 Nigeria time: 6 months = N2,000, 1 year = N4,000.
// Offer amounts are accepted only for payments made before the offer ends,
// plus one day's grace for checkouts already in progress at midnight.
const OFFER_ENDS_MS = Date.parse("2027-01-02T00:00:00+01:00");
const PLANS = {
  "6month": { plan: "6month", days: 182, amounts: [400000], offerAmounts: [200000] },
  "1year": { plan: "1year", days: 365, amounts: [800000], offerAmounts: [400000] },
};
function paidAtMs(tx) {
  const t = Date.parse(tx.paid_at || tx.paidAt || tx.transaction_date || tx.created_at || "");
  return Number.isNaN(t) ? Date.now() : t;
}
function amountsFor(p, tx) {
  return paidAtMs(tx) < OFFER_ENDS_MS ? [...p.amounts, ...p.offerAmounts] : p.amounts;
}

// N4,000 is both the normal 6-month price and the holiday 1-year price, so the
// amount alone is ambiguous. Use the plan the checkout sent in metadata, but
// only if the amount paid matches that plan's price; otherwise fall back to
// whichever plan the amount belongs to (never a longer plan than was paid for).
// Which programme the payment is for (sent by the checkout). Anything unknown
// counts as Critical Care, the original app.
const PROGRAMMES = ["ccn", "anaes", "periop", "neph", "onc", "gen", "mid", "ae", "phn", "paed", "geri", "psych"];
function resolveProgramme(tx) {
  let meta = tx.metadata;
  if (typeof meta === "string") { try { meta = JSON.parse(meta); } catch { meta = null; } }
  return PROGRAMMES.includes(meta?.programme) ? meta.programme : "ccn";
}

function resolvePlan(tx) {
  let meta = tx.metadata;
  if (typeof meta === "string") { try { meta = JSON.parse(meta); } catch { meta = null; } }
  const asked = PLANS[meta?.plan];
  if (asked && amountsFor(asked, tx).includes(tx.amount)) return asked;
  return Object.values(PLANS).find((p) => amountsFor(p, tx).includes(tx.amount)) || null;
}

Deno.serve(async (req) => {
  if (req.method !== "POST") return new Response("ok", { status: 200 });

  try {
    const rawBody = await req.text();

    const paystackSecret = Deno.env.get("PAYSTACK_SECRET_KEY");
    if (!paystackSecret) throw new Error("Server misconfigured: PAYSTACK_SECRET_KEY not set");

    // Verify this request genuinely came from Paystack before trusting anything in it.
    const signature = req.headers.get("x-paystack-signature") || "";
    const expected = crypto.createHmac("sha512", paystackSecret).update(rawBody).digest("hex");
    if (signature !== expected) {
      return new Response("invalid signature", { status: 401 });
    }

    const event = JSON.parse(rawBody);

    // Only act on successful charges — ignore everything else (refunds,
    // disputes, subscription events, etc.), but always return 200 so
    // Paystack doesn't keep retrying events we don't care about.
    if (event.event !== "charge.success") {
      return new Response("ignored", { status: 200 });
    }

    const tx = event.data;
    const reference = tx.reference;
    const email = tx.customer?.email;
    if (!reference || !email) return new Response("missing reference/email", { status: 200 });

    const planInfo = resolvePlan(tx);
    if (!planInfo) return new Response("amount does not match a known plan", { status: 200 });

    const programme = resolveProgramme(tx);
    const admin = createClient(Deno.env.get("SUPABASE_URL"), Deno.env.get("SUPABASE_SERVICE_ROLE_KEY"));

    const { data: profile } = await admin
      .from("profiles")
      .select("id")
      .ilike("email", email)
      .maybeSingle();

    // No matching account (paid before signing up, or paid with a different
    // email than their account) — acknowledge the webhook so Paystack stops
    // retrying, but there's no user to attach this to yet. Falls to the same
    // manual-reconciliation process used for the earlier backlog.
    if (!profile) return new Response("no matching account", { status: 200 });

    const { data: existing } = await admin
      .from("subscriptions")
      .select("expires_at")
      .eq("user_id", profile.id)
      .eq("status", "active")
      .eq("programme", programme)
      .gt("expires_at", new Date().toISOString())
      .order("expires_at", { ascending: false })
      .limit(1)
      .maybeSingle();

    const base = existing?.expires_at ? new Date(existing.expires_at) : new Date();
    const expiresAt = new Date(base.getTime() + planInfo.days * 24 * 60 * 60 * 1000);

    const { error: upsertErr } = await admin.from("subscriptions").upsert(
      {
        user_id: profile.id,
        plan: planInfo.plan,
        status: "active",
        paystack_reference: reference,
        amount_kobo: tx.amount,
        starts_at: new Date().toISOString(),
        expires_at: expiresAt.toISOString(),
        // Critical Care rows rely on the column default, so this still works
        // before schema_programmes.sql has been run.
        ...(programme !== "ccn" ? { programme } : {}),
      },
      { onConflict: "paystack_reference" }
    );
    if (upsertErr) throw upsertErr;

    return new Response("ok", { status: 200 });
  } catch (err) {
    console.error("paystack-webhook error:", err);
    // Still return 200 so Paystack doesn't hammer this endpoint with retries
    // for an error that a retry won't fix; the failure is visible in logs.
    return new Response("error logged", { status: 200 });
  }
});
