// Supabase Edge Function: send-push
//
// Broadcasts a web push notification to every stored subscription. Two ways
// to call it:
//   1. As a signed-in admin (from the Admin > Notifications screen) — the
//      caller's JWT is checked against profiles.role = 'admin'.
//   2. As a scheduled job (e.g. pg_cron + pg_net for a daily reminder) —
//      send header `x-cron-secret: <CRON_SECRET>` instead of a user JWT.
//
// Required secrets (set via the Supabase Dashboard's Edge Functions > Secrets UI):
//   VAPID_PUBLIC_KEY          - from the web-push VAPID keypair
//   VAPID_PRIVATE_KEY         - from the web-push VAPID keypair (keep secret)
//   VAPID_SUBJECT              - "mailto:gurumkanenfot01@gmail.com"
//   CRON_SECRET                 - any random string, only needed for scheduled sends
//   SUPABASE_URL / SUPABASE_SERVICE_ROLE_KEY / SUPABASE_ANON_KEY - auto-provided

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import webpush from "npm:web-push@3";

const CORS_HEADERS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type, x-cron-secret",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS_HEADERS });

  try {
    const admin = createClient(Deno.env.get("SUPABASE_URL"), Deno.env.get("SUPABASE_SERVICE_ROLE_KEY"));

    const cronSecret = req.headers.get("x-cron-secret");
    const isCron = cronSecret && cronSecret === Deno.env.get("CRON_SECRET");

    if (!isCron) {
      const authHeader = req.headers.get("Authorization");
      if (!authHeader) throw new Error("Missing Authorization header");
      const userClient = createClient(
        Deno.env.get("SUPABASE_URL"),
        Deno.env.get("SUPABASE_ANON_KEY"),
        { global: { headers: { Authorization: authHeader } } }
      );
      const { data: userData, error: userErr } = await userClient.auth.getUser();
      if (userErr || !userData?.user) throw new Error("Could not authenticate caller");
      const { data: profile } = await admin.from("profiles").select("role").eq("id", userData.user.id).single();
      if (profile?.role !== "admin") return json({ success: false, error: "Admins only" }, 403);
    }

    const { title, body, url, audience, exclude_juth, programme: reqProgramme } = await req.json();
    // Each app notifies only its own users. Calls without a programme (older
    // apps, scheduled reminders) are for Critical Care, the original app.
    const PROGRAMMES = ["ccn", "anaes", "periop", "neph", "onc", "gen", "mid", "ae", "phn", "paed", "geri", "psych"];
    const programme = PROGRAMMES.includes(reqProgramme) ? reqProgramme : "ccn";
    if (!title || !body) throw new Error("title and body are required");

    webpush.setVapidDetails(
      Deno.env.get("VAPID_SUBJECT") || "mailto:gurumkanenfot01@gmail.com",
      Deno.env.get("VAPID_PUBLIC_KEY"),
      Deno.env.get("VAPID_PRIVATE_KEY")
    );

    // audience: "all" (default) sends to every device with push enabled.
    // "subscribers" restricts to devices belonging to a user with a
    // currently-active paid subscription — used for the referral-reminder
    // send, which only makes sense for people who are already paying and
    // presumably happy with the app.
    let subs, subsErr;
    if (audience === "subscribers") {
      const { data: activeSubs, error: activeErr } = await admin
        .from("subscriptions")
        .select("user_id")
        .eq("programme", programme)
        .eq("status", "active")
        .gt("expires_at", new Date().toISOString());
      if (activeErr) throw activeErr;
      const userIds = [...new Set((activeSubs || []).map((s) => s.user_id))];
      if (userIds.length) {
        ({ data: subs, error: subsErr } = await admin
          .from("push_subscriptions")
          .select("id, endpoint, p256dh, auth")
          .in("user_id", userIds));
      } else {
        subs = [];
      }
    } else {
      ({ data: subs, error: subsErr } = await admin.from("push_subscriptions").select("id, endpoint, p256dh, auth"));
    }
    if (subsErr) throw subsErr;

    // Keep only devices registered from this app (push_subscriptions.programme,
    // added by supabase/schema_programme_members.sql; skipped if not run yet).
    if (subs?.length) {
      const { data: tagged, error: tagErr } = await admin.from("push_subscriptions").select("id").eq("programme", programme);
      if (!tagErr) {
        const keep = new Set((tagged || []).map((r) => r.id));
        subs = subs.filter((x) => keep.has(x.id));
      }
    }

    // exclude_juth: leave out devices of members whose school or hospital is JUTH
    // (Jos University Teaching Hospital), e.g. for the private-class promotion.
    if (exclude_juth && subs?.length) {
      const { data: juth, error: juthErr } = await admin
        .from("profiles")
        .select("id")
        .or("school.ilike.%JUTH%,school.ilike.%Jos University Teaching Hospital%,hospital.ilike.%JUTH%,hospital.ilike.%Jos University Teaching Hospital%");
      if (juthErr) throw juthErr;
      const skip = new Set((juth || []).map((p) => p.id));
      if (skip.size) {
        const { data: owners, error: ownErr } = await admin.from("push_subscriptions").select("id, user_id").in("id", subs.map((x) => x.id));
        if (ownErr) throw ownErr;
        const drop = new Set((owners || []).filter((o) => skip.has(o.user_id)).map((o) => o.id));
        subs = subs.filter((x) => !drop.has(x.id));
      }
    }

    const payload = JSON.stringify({ title, body, url: url || "/" });
    let sent = 0;
    const deadIds = [];

    await Promise.all(
      (subs || []).map(async (s) => {
        try {
          await webpush.sendNotification(
            { endpoint: s.endpoint, keys: { p256dh: s.p256dh, auth: s.auth } },
            payload
          );
          sent++;
        } catch (err) {
          if (err.statusCode === 404 || err.statusCode === 410) deadIds.push(s.id);
        }
      })
    );

    if (deadIds.length) await admin.from("push_subscriptions").delete().in("id", deadIds);

    return json({ success: true, sent, total: (subs || []).length, removed: deadIds.length }, 200);
  } catch (err) {
    return json({ success: false, error: err.message || "Unknown error" }, 500);
  }
});

function json(body, status) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS_HEADERS, "Content-Type": "application/json" },
  });
}
