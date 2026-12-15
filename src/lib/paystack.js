import { PROGRAMME_ID } from "../programmes.js";
import { supabase } from "./supabase.js";

const PAYSTACK_PUBLIC_KEY = import.meta.env.VITE_PAYSTACK_PUBLIC_KEY;

// Holiday prices on every app until 1 January 2027 00:00 (Nigeria time), then
// the normal prices return by themselves. The payment Edge Functions accept the
// offer amounts only for payments made before the offer ends (plus a day's grace).
export const OFFER_ENDS = new Date("2027-01-01T00:00:00+01:00");
export const OFFER_ON = Date.now() < OFFER_ENDS.getTime();
const NORMAL = { "6month": 4000, "1year": 8000 };
const OFFER = { "6month": 2000, "1year": 4000 };
const naira = OFFER_ON ? OFFER : NORMAL;
export const PLANS = {
  "6month": { label: "6 Months", amountKobo: naira["6month"] * 100, amountNaira: naira["6month"], normalNaira: NORMAL["6month"] },
  "1year": { label: "1 Year", amountKobo: naira["1year"] * 100, amountNaira: naira["1year"], normalNaira: NORMAL["1year"] },
};
export const PRICE_TEXT = `₦${PLANS["6month"].amountNaira.toLocaleString()} for 6 months or ₦${PLANS["1year"].amountNaira.toLocaleString()} for 1 year`;

let scriptPromise = null;
function loadPaystackScript() {
  if (typeof window !== "undefined" && window.PaystackPop) return Promise.resolve();
  if (!scriptPromise) {
    scriptPromise = new Promise((resolve, reject) => {
      const s = document.createElement("script");
      s.src = "https://js.paystack.co/v1/inline.js";
      s.onload = resolve;
      s.onerror = () => reject(new Error("Could not load Paystack checkout — check your connection."));
      document.body.appendChild(s);
    });
  }
  return scriptPromise;
}

// Opens the Paystack Inline checkout, resolves with the transaction reference
// once the popup reports success. This is only the client-side signal — the
// caller must then send the reference to the verify-paystack-payment Edge
// Function, which is the only place that actually grants access.
export async function openPaystackCheckout({ email, plan }) {
  if (!PAYSTACK_PUBLIC_KEY) throw new Error("Payments aren't configured yet (missing Paystack public key).");
  const planInfo = PLANS[plan];
  if (!planInfo) throw new Error("Unknown plan.");

  await loadPaystackScript();

  return new Promise((resolve, reject) => {
    const handler = window.PaystackPop.setup({
      key: PAYSTACK_PUBLIC_KEY,
      email,
      amount: planInfo.amountKobo,
      currency: "NGN",
      metadata: { plan, programme: PROGRAMME_ID },
      callback: (response) => resolve(response.reference),
      onClose: () => reject(new Error("Payment window closed before completing.")),
    });
    handler.openIframe();
  });
}

// Sends the reference to the Edge Function for real, server-side verification.
export async function verifyPaystackPayment(reference) {
  const { data, error } = await supabase.functions.invoke("verify-paystack-payment", {
    body: { reference },
  });
  if (error) throw new Error(error.message || "Payment verification failed.");
  if (!data?.success) throw new Error(data?.error || "Payment could not be verified.");
  return data; // { success, plan, expires_at }
}
