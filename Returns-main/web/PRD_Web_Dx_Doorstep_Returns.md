# **PRD: Web Dx Doorstep Returns**

Author: [Parth Pancholi](mailto:parth.pancholi@doordash.com)
Team: [Andre Jacobovitz](mailto:andre.jacobovitz@doordash.com), [Ria Thakkar](mailto:ria.thakkar@doordash.com), [Amit Yadav](mailto:a.yadav@doordash.com), [James Lo](mailto:james.lo@doordash.com), [David Nguyen](mailto:david.nguyen2@doordash.com), [François Lambert](mailto:francois.lambert@doordash.com), [Shehab Mohsen](mailto:shehab.mohsen@doordash.com), [Salonee Gupta](mailto:salonee.gupta@doordash.com), [Katie Tubbs](mailto:katie.tubbs@doordash.com), [Gustavo Barbosa](mailto:gustavo.barbosa@doordash.com)
Last Date Updated: Mar 15, 2026

---

## **1. Product Overview**

Today, the DoorDash web experience only supports in-store (drop-off) returns: customers select items, receive a barcode, and must physically go to a merchant location. The Dasher Doorstep Pickup option — where a Dx picks up the item from the customer's doorstep and returns it to the store on their behalf — is being launched on mobile (Cx App, iOS + Android) as part of Dx Doorstep Returns M1. However, this experience is entirely absent from the web platform.

This PRD defines the **Web Dx Doorstep Returns** milestone, which brings the Dasher pickup return method to the DoorDash consumer web experience. The goal is to give web customers the same choice between "Return in store" (free) and "Dasher pick-up" ($X.99 fee) that mobile customers receive, with equivalent checkout, tracking, and refund confirmation flows adapted for a desktop/responsive web layout.

This is scoped as a **separate milestone** from the mobile M1 launch, leveraging the same backend APIs (`PreviewReturnOrder`, `CreateReturnOrder`, OTS tracking) with a net-new web frontend.

### Why now

- **~30% of DoorDash retail orders originate on web.** Excluding web from Dx Returns limits the addressable return volume and creates an inconsistent cross-platform experience.
- **Web customers skew toward higher-AOV categories** (electronics, home) where return rates are 20–40%. These are precisely the customers who benefit most from doorstep convenience.
- **Backend is platform-agnostic.** The `PreviewReturnOrder` and `CreateReturnOrder` APIs, fulfillment layer, OTS tracking, and CnR refund flows built for mobile M1 require zero backend changes for web.
- **Reduces friction for existing returners.** Customers who placed an order on web currently must switch to the mobile app to initiate a Dx return. This breaks the experience and suppresses conversion.

---

## **2. Product Scope**

* **Surface**
  * Consumer Web (doordash.com)
* **Device Type**
  * Desktop browsers (Chrome, Safari, Firefox, Edge)
  * Responsive web (tablet + mobile web)
* **Submarkets**
  * Same as Dx Returns M1: Tri-state area submarket list
  * NYC will only be enabled for employees
* **Cohorts**

| Who | Cohort |
| :---- | :---- |
| **Mx** | All Mx (same as mobile M1). |
| **Cx** | All Cx, excluding new accounts + those flagged for CnR risk segments (same exclusion list as mobile M1: 01.existing - high risk, 02a.existing - Mid-High, 02a.existing - Mid-High-Hard to Verify, 02c.existing - Mid-High-Easy to Verify, 04.new - high risk, 05a.new - Mid risk, 05a.new - Mid-Hard to Verify, 05c.new - Mid-Easy to Verify, 06.new - low risk). |
| **Dx** | Dx that have completed 5+ Retail orders in L30D (same as mobile M1). |

* **Orders**
  * Only orders with a readable barcode from the original receipt
* **Fraud Limits**
  * Only orders <$100 are eligible
  * Only 1 Dx Return per day per Cx
  * Only 1 Dx Return per day per Dx
* **Dx Pay**
  * Same pay structure as mobile M1 (full pay for happy path + Mx decline, half pay for Cx no-show)
* **Store Hours**
  * Same as mobile M1

### In Scope

- Return method selection on web (in-store vs Dasher pickup)
- Dx pickup checkout flow on web (address, scheduling, fee, refund preview, submission)
- Dx return order tracking on web (live map, status updates, ETA)
- Dx return completion and refund confirmation on web
- Cx cancellation of Dx return on web
- Responsive design for desktop, tablet, and mobile web
- Email and browser notifications for tracking events

### Out of Scope

- Dx App changes (no changes; Dx flow is mobile-only by nature)
- Backend API changes (all APIs from mobile M1 are reused as-is)
- New fraud guardrails (M2 scope, mobile-first)
- Exchanges or TBYB flows
- Push notifications (web push is a separate platform capability; rely on email + in-page updates)

---

## **3. Product Artifacts**

* [Product Brief: Dx Doorstep Returns](https://docs.google.com/document/u/0/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg/edit)
* [Mobile Cx App Figma (M1)](https://www.figma.com/design/Kcxwi8qru4lrnMr0R8FCeh/Returns-2026?node-id=1384-146720&t=w9iBOMmaWYxgXBfW-0)
* [Dx App Figma (M1)](https://www.figma.com/design/l6MpRQIctwe3nCeUKVEMp7/26Q1-%7C-Dx-Return?node-id=1-67&p=f&t=DzGTkHHH8anqSpFo-0)
* Web Figma: `Figma/DxReturnsInitiation/web/`
* Web Figma Design Spec: `/Workspace/Product Documents/Web_Dx_Returns_Figma_Spec.md`
* Existing Web Returns Figma: `Figma/DxReturnsInitiation/web/` (newreturn1–4.png, pastreturn.png)

---

## **4. Success Metrics**

| Metric | Target | Rationale |
| :---- | :---- | :---- |
| **Dx Return Initiation Rate (Web)** | ≥50% of mobile initiation rate within 4 weeks of launch | Web historically underindexes on new feature adoption; 50% parity is a strong signal |
| **Dx Return Completion Rate (Web)** | 80% | Parity with mobile M1 target; backend and Dx flow are identical |
| **Return Method Selection Rate** | ≥20% of web returners choose Dasher pickup | Validates that web customers value doorstep convenience |
| **Cx Satisfaction (Web Dx Returns)** | 95% report experience as trustworthy | Parity with mobile M1 target |
| **Cross-Platform Return Leakage** | <5% of web Cx switch to mobile app to initiate a Dx return | Validates that web experience is sufficient; no need to app-switch |
| **Web Return Page Load Time** | <2s P95 | Performance bar for tracking page with live map |

---

## **5. Project Milestones**

| Epic Story | Surface | GTM Plan |
| :---- | :---- | :---- |
| **[Epic 1](#epic-1-return-entry-points)**: Return Entry Points | **Web** | Ship with existing web returns |
| **[Epic 2](#epic-2-return-method-selection)**: Return Method Selection | **Web** | Gated behind same Dx Returns feature flag as mobile |
| **[Epic 3](#epic-3-dx-pickup-checkout)**: Dx Pickup Checkout | **Web** | Gated behind same Dx Returns feature flag |
| **[Epic 4](#epic-4-dx-return-tracking)**: Dx Return Tracking | **Web** | Gated behind same Dx Returns feature flag |
| **[Epic 5](#epic-5-return-completion--refund)**: Return Completion & Refund | **Web** | Gated behind same Dx Returns feature flag |
| **[Epic 6](#epic-6-cancellation--error-states)**: Cancellation & Error States | **Web** | Gated behind same Dx Returns feature flag |

---

## **6. Requirements**

### **Epic 1 (Return Entry Points):** As a Cx on the web Order Complete/Order Details page, I want to see a clear entry point to start a return, so I can initiate the process without navigating through Help menus.

*Note: Entry point 1.1 already exists on web (see newreturn1.png). Requirements here capture modifications needed for Dx Returns awareness.*

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **1.1** | **Existing Entry Point** | As a Cx on the Order Complete page, I see "Need to make a return?" with a "Start a return" button. This already exists and requires no changes. | newreturn1.png | **Exists** |
| **1.2** | **Dx Returns Badge** | As a Cx on the Order Complete page for an eligible order, I want to see a badge or subtitle near "Start a return" that says "Free drop-off or Dasher pick-up available", so I'm aware of the new option before entering the flow. | — | **P1** |
| **1.3** | **Returns Filter (Orders Page)** | As a Cx on the web Orders page, I want a "Returns" filter (consistent with mobile) to view only orders with returns. | — | **P1** |
| **1.4** | **Return Status on Order Card** | As a Cx, for orders with an active Dx return, I want the order card to show "Dasher returning your items" with a "Track return" CTA, so I can quickly access the tracking page. | — | **P0** |
| **1.5** | **Past Dx Return on Order Card** | As a Cx, for orders with a completed Dx return, I want the order card to show "Return complete" with a "View return" CTA. | pastreturn.png (adapted) | **P0** |

---

### **Epic 2 (Return Method Selection):** As a Cx initiating a return on web, after selecting my items and reasons, I want to choose between returning in-store (free) and Dasher pick-up ($X.99), so I can pick the option that balances convenience and cost for me.

*This is the key net-new screen that does not exist on web today. On mobile, this is Epic 3 (ref 3.1) in the Cx App PRD.*

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **2.1** | **Return Method Card** | As a Cx, after selecting items and providing return reasons, I want to see a "How would you like to return?" screen with two clearly distinct options: (1) **Return in store** — "Free · Drop off at any [Merchant]" (2) **Dasher pick-up** — "$X.99 · A Dasher picks up from your door" Each option is a selectable card. "Return in store" is selected by default. | Web Figma Spec: Screen 4 | **P0** |
| **2.2** | **Dx Pickup Unavailable State** | As a Cx, if Dx pickup is not available (ineligible cohort, order >$100, daily limit reached, no Dx availability, outside submarket), I want the "Dasher pick-up" card to be visually disabled with a brief explanation (e.g., "Not available for this order" or "Dasher pick-up unavailable in your area"). | — | **P0** |
| **2.3** | **Eligibility Tooltip** | As a Cx, I want an info icon (i) on the "Dasher pick-up" card that, on hover/click, explains eligibility criteria: "Available for orders under $100 in select areas. Items must be in original packaging." | — | **P1** |
| **2.4** | **Method Selection Persistence** | As a Cx, if I navigate back from the checkout screen to the method selection screen, my previous selection should be preserved. | — | **P0** |
| **2.5** | **CTA** | As a Cx, after selecting a return method, I want a "Continue" CTA that takes me to the appropriate checkout screen (in-store summary or Dx pickup checkout). | — | **P0** |

---

### **Epic 3 (Dx Pickup Checkout):** As a Cx who selected Dasher pick-up on web, I want to confirm my pickup address, select a pickup time, review the fee breakdown and refund estimate, and submit my return — all on a single checkout-style page — so I can commit to the return with full financial transparency.

*This maps to mobile Cx App PRD Epic 3, refs 3.4–3.8.*

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **3.1** | **Page Header** | As a Cx, I want to see a clear page header: "Dasher pick-up" with a subtitle: "A Dasher will pick up your items and return them to [Merchant] on your behalf." | Web Figma Spec: Screen 5 | **P0** |
| **3.2** | **Pickup Address** | As a Cx, I want to see my default delivery address pre-filled as the pickup address, with the ability to edit it. The address component should match the existing DoorDash web checkout address editor. *Note: reuse the existing address component from the web checkout page.* | Web Figma Spec: Screen 5 | **P0** |
| **3.3** | **Pickup Address Validation** | As a Cx, if my pickup address is outside the eligible submarket, I want an inline error: "Dasher pick-up is not available at this address. You can still return in store for free." with a link back to method selection. | — | **P0** |
| **3.4** | **Pickup Time Selection** | As a Cx, I want to choose between "ASAP" and a scheduled pickup window. ASAP shows an ETA range (e.g., "25–40 min"). Scheduled shows available time slots for today and the next 2 days. *Note: pickup time slots are fetched from `GetDeliveryOptions` via RFS — same API as mobile.* | Web Figma Spec: Screen 5 | **P0** |
| **3.5** | **Items Summary** | As a Cx, I want to see a summary of the items I'm returning (image, name, quantity, price) in a collapsible section, so I can verify before submitting. | Web Figma Spec: Screen 5 | **P0** |
| **3.6** | **Refund Summary** | As a Cx, I want to see a detailed refund breakdown: item refund amounts, subtotal, tax refund, pickup fee ($X.99), and total refund. The refund estimate comes from `PreviewReturnOrder` API. *Note: include an (i) tooltip next to "Pickup fee" explaining: "This fee covers the Dasher picking up your item and returning it to the store."* | Web Figma Spec: Screen 5 | **P0** |
| **3.7** | **Refund Method** | As a Cx, I want to see which payment method will receive the refund (original card, last 4 digits). M1: always default to original payment method; no ability to change. | Web Figma Spec: Screen 5 | **P0** |
| **3.8** | **Refund Timing Disclosure** | As a Cx, I want to see a disclosure: "If your return is accepted by the store, it can take up to 4 days for the refund to process." | Web Figma Spec: Screen 5 | **P0** |
| **3.9** | **Submit CTA** | As a Cx, I want a prominent "Submit return" button that calls `CreateReturnOrder` with `RETURN_TYPE_V2_RETAIL` and routes me to the tracking page on success. The CTA should be disabled while the request is in flight (loading state). | Web Figma Spec: Screen 5 | **P0** |
| **3.10** | **Submission Error Handling** | As a Cx, if `CreateReturnOrder` fails, I want an inline error banner: "Something went wrong. Please try again." with a retry CTA. If the failure is due to eligibility changes (e.g., daily limit now exceeded), the error should explain specifically: "This order is no longer eligible for Dasher pick-up." | — | **P0** |
| **3.11** | **Pickup Instructions (Optional)** | As a Cx, I want an optional text field to add pickup instructions for the Dasher (e.g., "Ring the doorbell", "Leave at the front desk"), up to 180 characters. | Web Figma Spec: Screen 5 | **P1** |

---

### **Epic 4 (Dx Return Tracking):** As a Cx who submitted a Dx return on web, I want to track the Dasher's progress in real time from pickup through store drop-off, so I feel confident my item is being handled correctly.

*This maps to mobile Cx App PRD Epic 4. The web version adapts the mobile tracking UX for a desktop-width layout.*

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **4.1** | **Tracking Page Layout** | As a Cx, after submitting a Dx return, I want to be taken to a full-width tracking page with: (Left panel) Live map showing Dasher location and route. (Right panel) Return status card with step-by-step progress. | Web Figma Spec: Screen 6 | **P0** |
| **4.2** | **Pickup Confirmed State** | As a Cx, when the return is first submitted, I want to see: Status: "Pickup confirmed" ETA range (e.g., "Your Dasher will arrive in 25–40 min") Dasher name and photo (once assigned) Pickup address Items being returned (collapsible) | Web Figma Spec: Screen 6 | **P0** |
| **4.3** | **Heading to You State** | As a Cx, when the Dasher is en route to my location, I want to see: Status: "Dasher is heading to you" Live Dasher location on the map Updated ETA Dasher name, photo, and contact options (call/text via masked number) | Web Figma Spec: Screen 6 | **P0** |
| **4.4** | **Dasher Arrived State** | As a Cx, when the Dasher arrives, I want to see: Status: "Dasher has arrived" Map zoomed to my location Timer: "Waiting for you — X:XX remaining" Instructions: "Hand your items to the Dasher" | Web Figma Spec: Screen 6 | **P0** |
| **4.5** | **Heading to Store State** | As a Cx, after the Dasher picks up my items, I want to see: Status: "Heading to [Merchant]" Live Dasher location on map showing route to store Updated ETA to store | Web Figma Spec: Screen 6 | **P0** |
| **4.6** | **At Store State** | As a Cx, when the Dasher arrives at the store, I want to see: Status: "At [Merchant] — returning your items" Map zoomed to store location | Web Figma Spec: Screen 6 | **P0** |
| **4.7** | **Return Complete State** | As a Cx, when the store accepts my return, I want to see: Status: "Return complete" with a green checkmark Refund summary: amount, card, estimated processing time CTA: "View refund details" → links to order details page | Web Figma Spec: Screen 7 | **P0** |
| **4.8** | **Email Notifications** | As a Cx, I want email notifications at each major state change: (1) Pickup confirmed (2) Dasher heading to you (3) Dasher picked up items (4) Return complete + refund issued. *Note: same email templates as mobile M1 — no new templates needed.* | — | **P0** |
| **4.9** | **Browser Tab Title** | As a Cx tracking a return, I want the browser tab title to update with status (e.g., "Dasher heading to you — DoorDash"), so I can track progress even when the tab is not focused. | — | **P1** |
| **4.10** | **Responsive Tracking Layout** | As a Cx on a narrow viewport (tablet or mobile web), the tracking page should stack vertically: map on top, status card below. | — | **P0** |
| **4.11** | **Real-Time Updates** | As a Cx, the tracking page should update in real time via WebSocket/SSE without requiring manual refresh. Dasher location updates every 5 seconds. Status transitions update immediately on DIP event. | — | **P0** |

---

### **Epic 5 (Return Completion & Refund):** As a Cx whose Dx return is complete, I want to see clear refund confirmation on the web order details page, so I know the return succeeded and when to expect my money.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **5.1** | **Order Page — Return Complete Banner** | As a Cx, on the Order Complete/Details page for an order with a completed Dx return, I want to see a prominent banner: "Return complete — Refund of $X.XX issued to [Card ending ****]" | pastreturn.png (adapted for Dx) | **P0** |
| **5.2** | **Refund Line Item** | As a Cx, in the order price breakdown, I want to see the refund as a negative line item with the pickup fee also shown, so the financial outcome is transparent. | — | **P0** |
| **5.3** | **Return Timeline** | As a Cx, I want to see a visual timeline of the return journey: "Return requested → Dasher picked up → Returned to store → Refund issued", with timestamps for each step. | — | **P1** |
| **5.4** | **Refund Processing Disclosure** | As a Cx, below the refund banner, I want to see: "If a DoorDash charge is pending on your statement, it will be removed within 24 hours. Charges will be refunded to your original payment method." | — | **P0** |

---

### **Epic 6 (Cancellation & Error States):** As a Cx, I want the ability to cancel a Dx return and to understand what happens when issues occur (Dx can't pick up, Mx declines), so I'm never left in an ambiguous state.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **6.1** | **Cx Cancels Before Dx Assignment** | As a Cx, before a Dasher has been assigned, I want a "Cancel return" link on the tracking page that immediately cancels the return with a confirmation modal: "Are you sure you want to cancel this return? You can still return in store for free." | — | **P0** |
| **6.2** | **Cx Cancels After Dx Assignment** | As a Cx, after a Dasher has been assigned but before pickup, I want "Cancel return" to be available via the Help menu. A modal should explain: "Your Dasher is already on the way. Cancelling now means the Dasher will not pick up your items. You can still return in store for free." Cancellation calls the existing cancel API. | — | **P0** |
| **6.3** | **Cx Cancels After Pickup** | As a Cx, after the Dasher has picked up my items, the "Cancel return" option should be disabled/hidden. A Help menu note should explain: "Your Dasher has your items and is heading to the store. The return can no longer be cancelled." | — | **P0** |
| **6.4** | **Dx Cancels (Cx No-Show)** | As a Cx, if the Dasher cancels because I was not available, I want the tracking page to update: Status: "Pickup cancelled" Explanation: "The Dasher was unable to reach you. You can start a new return or return in store." CTA: "Start a new return" | — | **P0** |
| **6.5** | **Mx Declines Return** | As a Cx, if the merchant declines my return, I want the tracking page to update: Status: "Return not accepted by store" Explanation: "The store was unable to accept your return. Your refund will still be processed." Refund confirmation (per M1 policy: Cx refunded even if Mx declines). | — | **P0** |
| **6.6** | **Dx Unassignment / No Dx Available** | As a Cx, if no Dasher is available after a configurable timeout, I want the tracking page to show: Status: "We couldn't find a Dasher" Explanation: "No Dashers are available for pickup right now. You can try again later or return in store for free." CTAs: "Try again" (resubmits) / "Return in store instead" (switches to barcode flow). | — | **P0** |
| **6.7** | **Session Expiry / Auth** | As a Cx, if my web session expires while on the tracking page, I should be redirected to login and then returned to the tracking page after authentication. | — | **P0** |

---

## **7. Alternative Flows & Edge Cases**

### **7.1 Address Edge Cases**

| Scenario | Solution |
| ----- | ----- |
| Cx changes address to ineligible submarket during checkout | Inline error: "Dasher pick-up is not available at this address." Offer fallback to in-store. |
| Cx address is a PO Box | Inline error: "Dasher pick-up requires a physical address." |
| Cx address is incomplete / unresolvable | Standard address validation error from existing web checkout address component. |

### **7.2 Timing Edge Cases**

| Scenario | Solution |
| ----- | ----- |
| Cx submits return near store closing time | `GetDeliveryOptions` returns no ASAP slot; only show scheduled slots for next business day. If no slots available, show: "No pickup times available today. Try scheduling for tomorrow." |
| Store is closed | "Dasher pick-up" card disabled with: "The store is currently closed. Pick-up will be available during store hours." |
| Cx schedules return, then store hours change | If the scheduled slot becomes invalid, Cx receives email: "Your scheduled pickup time is no longer available. Please reschedule." Tracking page shows rescheduling UI. |

### **7.3 Order Edge Cases**

| Scenario | Solution |
| ----- | ----- |
| Cx already used their daily Dx return limit | "Dasher pick-up" card disabled: "You've already used Dasher pick-up today. Try again tomorrow or return in store." |
| Order exceeds $100 threshold | "Dasher pick-up" card disabled: "Dasher pick-up is available for orders under $100." |
| Item is no longer eligible (e.g., return window passed between item selection and method selection) | Error on "Continue": "One or more items are no longer eligible for return. Please review your items." Route back to item selection. |
| Cx has an in-progress Dx return for the same order | Prevent duplicate: "You already have a return in progress for this order. Track your return." |

### **7.4 Browser/Platform Edge Cases**

| Scenario | Solution |
| ----- | ----- |
| WebSocket connection drops during tracking | Automatic reconnection with exponential backoff. After 3 failures, show: "Having trouble updating. Refresh the page to see the latest status." with a refresh CTA. |
| Cx opens tracking page in a new tab while checkout is in progress | Tracking page detects no active return for the order and shows the order details page instead. |
| Cx uses mobile web (narrow viewport) | All screens are responsive. Tracking page stacks map above status card. Checkout is single-column. |

---

## **8. Technical Requirements**

### **8.1 Backend (No Changes Required)**

All backend APIs built for mobile M1 are platform-agnostic and will be consumed by the web frontend as-is:

| API | Purpose | Status |
| :---- | :---- | :---- |
| `PreviewReturnOrder` | Returns refund estimate, eligible return methods, delivery options | Built for M1 |
| `CreateReturnOrder` (with `RETURN_TYPE_V2_RETAIL`) | Submits the Dx return order | Built for M1 |
| `GetDeliveryOptions` (via RFS) | Returns available pickup time slots | Built for M1 |
| OTS / DIP events (`DOORSTEP_RETURN_*`) | Powers real-time tracking | Built for M1 |
| CnR `createOrderResolution` / `acceptOrderResolution` | Refund preview and confirmation | Built for M1 |
| Dx Assignment | Auto-assigns a Dx | Built for M1 |

### **8.2 Frontend (Net-New)**

| Component | Description | Complexity |
| :---- | :---- | :---- |
| **Return Method Selection Page** | New page with two selectable cards. Fetches eligibility from `PreviewReturnOrder`. | Medium |
| **Dx Pickup Checkout Page** | Address editor (reuse existing), time slot picker, refund summary, submit CTA. | Medium |
| **Tracking Page** | Live map (reuse existing OTS map component), status card with step-based progress, WebSocket connection for real-time updates. | High |
| **Order Details Adaptations** | Return status banner, refund line items, return timeline. | Low |
| **Responsive Layouts** | All new pages must be responsive (desktop, tablet, mobile web). | Medium |

### **8.3 Feature Flagging**

- Web Dx Returns will be gated behind the same feature flag used for mobile Dx Returns M1 (`dx_returns_enabled`).
- An additional web-specific flag (`dx_returns_web_enabled`) allows independent rollout.
- Eligibility checks are server-side (same as mobile) — the web frontend simply renders based on the `PreviewReturnOrder` response.

### **8.4 Analytics Events**

| Event | Trigger | Properties |
| :---- | :---- | :---- |
| `web_return_method_viewed` | Cx sees the return method selection screen | order_id, eligible_methods, surface=web |
| `web_return_method_selected` | Cx selects a return method | order_id, method (in_store / dx_pickup), surface=web |
| `web_dx_checkout_viewed` | Cx sees the Dx pickup checkout page | order_id, surface=web |
| `web_dx_return_submitted` | Cx submits a Dx return | order_id, pickup_type (asap / scheduled), fee, refund_estimate, surface=web |
| `web_dx_return_submit_error` | `CreateReturnOrder` fails | order_id, error_code, surface=web |
| `web_dx_tracking_viewed` | Cx views the tracking page | order_id, return_status, surface=web |
| `web_dx_return_cancelled` | Cx cancels a Dx return | order_id, cancel_stage (pre_assignment / post_assignment), surface=web |
| `web_dx_return_completed` | Dx return reaches terminal state | order_id, outcome (completed / declined / cancelled), surface=web |

---

## **9. Open Questions & Future Considerations**

| # | Question | Owner | Status |
| :---- | :---- | :---- | :---- |
| 1 | Should we support web push notifications for return tracking, or rely solely on email + in-page updates? | Parth / Eng | Open |
| 2 | Should the web tracking page support photo capture for M2 fraud guardrails (e.g., Cx taking a photo of the item before handing it to Dx)? Desktop webcam UX is poor — consider mobile-web-only. | Andre / Design | Open |
| 3 | Should we show Dasher contact options (call/text) on web? Call works via `tel:` protocol; text works via masked SMS. Desktop calling UX is unusual — consider hiding on desktop, showing on mobile web. | Design | Open |
| 4 | Should the tracking page auto-scroll or highlight the current step, or should we show all steps expanded on desktop given the wider viewport? | Design | Open |
| 5 | Do we want to A/B test default selection on the method screen (in-store selected by default vs no default) to measure Dx pickup adoption? | Andre / Katie | Open |
| 6 | For M2+, should web support the "schedule for later" functionality with calendar-based UI, or keep parity with mobile's time-slot picker? | Design | Future |

---

## **10. Success Criteria & Launch Readiness**

### Pre-Launch Checklist

- [ ] All P0 requirements implemented and QA'd across Chrome, Safari, Firefox, Edge
- [ ] Responsive design verified on desktop (1440px+), tablet (768–1024px), and mobile web (<768px)
- [ ] Feature flag `dx_returns_web_enabled` tested in staging with flag on/off
- [ ] Analytics events firing correctly for all key actions
- [ ] WebSocket/SSE tracking updates verified end-to-end with test Dx return
- [ ] Email notifications triggering at each state change
- [ ] Error states tested: ineligible order, submission failure, Dx unavailable, Mx decline, Cx cancel
- [ ] Performance: tracking page load <2s P95, checkout page load <1s P95
- [ ] Accessibility: WCAG 2.1 AA compliance for all new pages
- [ ] Cross-browser testing complete (latest 2 versions of each major browser)

### Launch Metrics (First 2 Weeks)

| Metric | Threshold | Action if Below |
| :---- | :---- | :---- |
| Web Dx Return initiation rate | >0.5% of eligible web Cx | Investigate discoverability; consider more prominent entry points |
| Web Dx Return completion rate | >70% | Investigate drop-off points in checkout/tracking |
| Web Dx Return submission error rate | <2% | Investigate API failures |
| Tracking page WebSocket reliability | >99% uptime | Investigate connection stability |

---

## **11. Appendix**

### A. Screen Reference

| Screen | Description | Figma Reference |
| :---- | :---- | :---- |
| Order Complete (existing) | Entry point with "Start a return" | newreturn1.png |
| Item Selection (existing) | "Which items do you want to return?" | newreturn2.png |
| Return Reason (existing) | Quantity, issue, details modal | newreturn3.png |
| Return Summary — In-Store (existing) | Barcode, receipt upload steps | newreturn4.png |
| **Return Method Selection (NEW)** | "How would you like to return?" — two cards | Web Figma Spec: Screen 4 |
| **Dx Pickup Checkout (NEW)** | Address, time, refund summary, submit | Web Figma Spec: Screen 5 |
| **Dx Return Tracking (NEW)** | Live map + status card | Web Figma Spec: Screen 6 |
| **Return Complete (NEW)** | Refund confirmation | Web Figma Spec: Screen 7 |
| Past Order — Return Started (existing, adapted) | Banner with "Show barcode" or "Track return" | pastreturn.png (adapted) |

### B. Related Documents

* PRD: Dx Doorstep Returns M1 (Cx App) — `/Workspace/Product Documents/PRD_ Dx Doorstep Returns M1 (1).md`
* PRD: Dx App Doorstep Returns M1 (Dx App) — `/Workspace/Product Documents/PRD_Dx_App_Returns_M1.md`
* Product Brief: Dx Doorstep Returns — `/Workspace/Product Documents/dx-returns-product-brief.md`
* Tech Strategy: NV Cx / Dx Returns + RL — `/Workspace/Technical Documents/NV Cx _ Dx Returns + RL Tech Strategy.md`
* Fraud Primer — `/Workspace/Product Documents/Primer_ Dx Returns and Fraud.md`
* NV Returns FPR — `/Workspace/NV Returns - FPR.md`
