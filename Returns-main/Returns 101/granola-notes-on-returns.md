# Granola Notes on Returns

Notes captured from meetings (via Granola) on **Dx Doorstep Returns** and related returns work. Includes content from your Returns-related Granola notes and linked docs. Sources: Granola/Drive docs, Slack threads.

---

## 1. Dx Doorstep Returns – Working Session (Dec 4, 2025)  
*Slack summary of Granola notes*

### Customer Item Verification Process

- **Mandatory barcode scanning** to validate the correct item.
- **Photo documentation at pickup**
  - Creates "Big Brother" psychological effect to reduce fraud.
  - Provides evidence trail for disputes.
- **Customer acknowledgment** required that item is new/undamaged.
  - Warning about **$4.99 redelivery fee** if merchant rejects return.
- **No dasher evaluation of item condition** — validation only.

### Merchant Acceptance Flow

**Three failure scenarios at merchant location:**

1. Item opened/used/damaged  
2. Fraud (e.g., "bag of rocks")  
3. Receipt issues/invalid barcode  

**Documentation when rejected:**

- Reason selection from predefined options  
- Photo evidence (mandatory)  
- Additional notes capability  
- **Immediate return to customer required** — no dasher retention of items  

### Fee Structure & Customer Charges

- **Base fee:** $4.99 for doorstep return service  
- **Additional $4.99 redelivery fee** if merchant rejects item  
- Customer pays redelivery for fraud/misuse cases  
- DoorDash absorbs redelivery cost for receipt failures  
- Fee designed to be economically neutral while encouraging adoption  

### Target Merchants for Launch

- **Best Buy:** High return rates, good receipt coverage (~90%), fraud testing  
- **Dick's Sporting Goods:** Apparel testing for used/damaged scenarios  
- **Lowe's:** Wide AOV range testing ($5–500+ items)  
- **Selection criteria:** High receipt readability, return appetite validation  

### Success Metrics Framework

**Primary input metrics:** Merchant acceptance rate target **95%+** (currently 4–15%); fraud containment; customer adoption at $4.99.  
**Output metric:** Increased retail purchases due to return confidence.  
**Exit criteria:** Ready to scale to additional merchants.

### Implementation Concerns

- Receipt coverage gaps across merchants (20–90% readable)  
- Dasher confrontation avoidance — no customer disputes  
- Chain of custody documentation at every handoff  
- Support ticket handling for edge cases/honest mistakes  
- Dasher compensation parity with existing task types  

---

## 2. Working Document: Dx Doorstep Returns  
*Full Granola/Drive doc – multiple sessions*

**Doc:** [Working Session: Dx Doorstep Returns](https://docs.google.com/document/d/1JtIfSpMbpQgMSrfoKtTSCBtE1EuLPF-rGcRhMXV0-7Q)  
**Author:** Andre Jacobovitz

### Dec 3, 2025 – Team Working Session

**Agenda:** Housekeeping → POV on riskiest hypothesis, target Mx, Cx charging → Review Cursor prototype → Review Salonee’s early designs.

**Project calendar:**

- 11/25 – Working Session 1: Kickoff  
- 12/03 – Working Session 2: Review prototype  
- 12/09 – Working Session 3: Review product brief draft  
- 12/12 – NV Product Brief Review 1  
- 12/19 – NV Product Brief Review 2 (if needed)  
- Mid-Jan – NV Design Review  
- Mid-Jan – Eng kickoff  

**Team POV – Riskiest hypotheses:**

1. **Mx accept returns >95% of the time** – clear Cx expectations, validation at pickup, clear receipts/barcodes.  
2. **Fraud contained to &lt;X%** – fraud guardrails for Cx and Dx.  
3. **Cx willing to pay a returns fee** – fee that is realistic and on path to VP neutrality.

**Target Mx for cupcake:**

- **Dick’s Sporting Goods** – apparel; test “unused/unopened.”  
- **Best Buy** – test fraud vector.  
- **Lowe’s** – lower AOV; test Cx willingness to pay.

**Fees:** Recommended $5–7 (below cost but realistic); prioritize uptake testing; market competitive; go-get to tackle costs.

---

### Dec 2, 2025 – Andre ↔ Seamus Working Session

**Riskiest hypotheses (priority):**

- **P0** – Mx accept returns >95%: expectations + validation + receipts/barcodes.  
- **P1** – Fraud contained to &lt;1%.  
- **P2** – Cx willing to pay a returns fee (VP neutral, not exorbitant).

**Mx data (orders eligible, returns/week, return rate, % legible receipts, fraud risk):**

| Mx              | Orders/wk | Returns/wk | Return rate | Legible receipts | Fraud risk |
|-----------------|-----------|------------|-------------|-------------------|------------|
| Target          | 116K      | 1.8K       | 7%          | 90%               | Medium     |
| Best Buy        | 13K       | 469        | 17%         | 89%               | High       |
| Lowe’s          | 13K       | 338        | 13%         | 88%               | Medium     |
| Dick’s Sporting | 5K        | 213        | 10%         | 85%               | High       |
| (Others in doc: PetSmart, Home Depot, Petco, Ulta, Sally Beauty, Michael’s.) |

**If Mx does not accept:**

- **Step 1:** Dx never confronts store; always records reason: (1) Fraud, (2) Open/Used/Not acceptable, (3) Receipt not accepted.  
- **Step 2:**  
  - Fraud → Cx not refunded; Dx keeps/disposes item.  
  - Open/Used → Explain to Cx, offer redelivery for $X; if Cx refuses, DD keeps item, Cx on “returns probation” X days.  
  - Receipt not accepted → DD eats cost.

**Cx ↔ Dx at pickup:**

- Dx scans barcode → if fail, return cannot proceed; Dx blames DD.  
- Dx takes photo of item (inside box). If fraud suspected, Dx does not confront Cx; can alert DD from car.  
- Dx redelivers to Cx after X mins; Cx not refunded.

**Cx pricing:**

- Dedicated pickup: $9.99.  
- Batched pickup: $4.99 (pick up on next order).

**Next steps:** Vibe code for in-person prototype Dec 3; fraud learnings discussion with Toluwani 12/4.

---

### Dec 1, 2025 – UPS Doorstep Returns (Nike experience)

- UPS offered 10+ delivery speed options; cheapest (UPS Ground) was **$21.85**.  
- Option to request pickup as soon as 15 minutes; confirmation email did not specify time.  
- Steps: Pick return option (store / bring to UPS / schedule pickup) → print label → select UPS service → select pickup time → checkout → pack box.  
- Missed initial delivery possible; no time in confirmation email.

---

### Nov 25, 2025 – Kickoff Session

**Timelines:** Early Dec – Product brief review MVP; Early Jan – Design review; Mid Jan (post hackathon) – Eng begins; Q2 – Dx Returns cupcake launch.

**Eng funding:** ~5 Eng NV Fx, ~5 Eng NV Cx for the year; work spans Cx, Fx, Fraud, Lx, Order Service, Support, THQ, DP.

**Working team:** PM Andre Jacobovitz, Nate Lemieux; TPM Kowsik Krishnan; EM Parth Pancholi, Gustavo Barbosa; S&O Seamus Creedon, Ria Thakkar, Juwon Lee; Designer Salonee Gupta (+ TBC Fx); Ax Katie Tubbs.

**Spicy topics (summary):**

- **Sequencing:** M1 Returns (Early Q2) → M2 Exchanges → Try before you buy → DP gating → DP Errands → 1P Mx returns.  
- **Cupcake scope:** ShopEx awareness, Returns flow option, new Dx task, Cx pickup validation (photos, barcode), Mx drop-off validation, money movement to original payment, lightweight fraud logging.  
- **Learning goals:** E2E without trust/fraud/flow failures; impact on Cx ordering behavior; charge up to VP neutral.  
- **Success criteria:** Primary = return completion rate 10% → X%; secondary = iGOV, DWR; constraint = acceptable fraud, VP downbar.  
- **Merchants:** Consider “tougher road” (e.g. Best Buy, Apparel, PetSmart); Target has high volume (160K return-eligible orders/wk, 2.5K initiated, 6% completion).  
- **Cx/Dx segments:** Exclude high-risk Cx; all Dx; no submarket focus but limit blast radius ~10%.  
- **Cx ↔ Dx:** Not contactless.  
- **Items:** No price min; check Legal for high subtotal limit; high limit can mitigate fraud.  
- **Fee:** Yes; test $9.99 (VP neutral) and $4.99; AI: Seamus/Andre on free returns at min subtotal (demand signal but not scalable).  
- **Receipts:** For cupcake, limit to orders with verified receipt image; troubleshoot ~25% without good receipt; consider card lookup.  
- **Refund timing:** After Dx returns to store (unlike Alcohol).  
- **Pickup validation:** Dx scans barcode, photo inside box (quick LLM validation); high value → photo ID. Dx never judges; if not valid, blame DD, Cx files support.  
- **Dx not confident:** Barcode fail → reject on the spot. Suspected fraud → no confrontation; Dx files “shady return” from car; redeliver to Cx, no refund.  
- **Cx not around:** Dx waits ~5 min → cancel return, half-pay; mirror Mx unassign; Dx contacts Cx.  
- **Mx decline:** Dx files “Mx not accepted”; if &lt;$X discard, if &gt;$X return to Cx (prefer return to Cx over no refund).  
- **Nobody in-store:** Reschedule next day; compensate Dx; consider no pickups ~2h before close.  
- **Dx misplaces item:** “Misplaced item” report → contract violation.  
- **Economics:** Seamus to build financial model; DRI Seamus for 2026 cost headwinds.

**Next steps:** Product brief ETA Dec 8; close dependencies per [2026 Planning - Doorstep Returns Xfn Ownership and Asks](https://docs.google.com/spreadsheets/u/0/d/1pItCeLnfdtigmpVwqZwTKDOXUgkOLdTAtObhgLtF8k8/edit) (Order, Fraud, Pricing).

**Appendix (designs):** Early Cx checkout mocks; Dx Returns from Wolt (Figma); Amazon Returns Cx↔Dx (Figma); Swipe and Unassign in-store (Figma).

---

## 3. Product Brief: Dx Doorstep Returns  
*Full Granola/Drive doc*

**Doc:** [Product Brief: Dx Doorstep Returns](https://docs.google.com/document/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg)  
**Author:** Andre Jacobovitz | **Date:** Dec 12, 2025

**Working team:** Andre Jacobovitz, Seamus Creedon, Ria Thakkar, Amit Yadav, Parth Pancholi, Salonee Gupta, Yunyu Zhou, Gustavo Barbosa, James Lo, Amrik Kochhar, Liz Osaki, Toluwani Omotinugbon, Kowsik Krishnan, Nate Lemieux.

### Executive summary

| Prompt | Description |
|--------|-------------|
| **Problem** | Cx hesitate to buy retail on DD because if the item doesn’t meet expectations, their only recourse is to schlep to the store. That burden (1) explains ~10% return completion, (2) undermines convenience, (3) suppresses conversion in apparel, electronics, beauty. |
| **Root causes** | [P0] Cx don’t have time to go to the store. [P1] Cx not confident they’ll be able to return (e.g. barcode didn’t work). |
| **Opportunity** | DD can’t win Retail without a convenient return experience. ~40% return rate in apparel, ~20% in other retail; Cx expect and will pay for hassle-free returns. Unlocks reverse logistics (exchanges, try-before-you-buy, errands). |
| **Approach** | Dx Doorstep Returns cupcake H1 2026. Validate: (1) returns acceptance 95%+, (2) Cx willing to pay returns fee on path to VP neutrality, (3) fraud contained. Three Mx: Dick’s (apparel E2E), Best Buy (fraud), Lowe’s (willingness to pay for low-price). Scale to all Retail Mx H2 2026. |
| **E2E TLDR** | ShopEx messaging; returns flow: “go to store” (free) vs “Doorstep Returns” (paid). $4.99 fee. At doorstep: Dx scans barcode, photographs item; barcode fail → cannot proceed. At store: Dx shows receipt, Mx accepts, Dx photos return receipt, Cx refunded in X hours. If Mx declines: document reason, redeliver to Cx for $4.99 redelivery fee. |
| **Biggest risks** | P0 bugs in Cx Returns flow; economics (can’t scale); Cx fraud (e.g. rocks in box); Dx fraud (claims Mx accepted, keeps item); Cx sentiment (Mx/Dx blame); Dx↔Cx confrontation; Cx blocked by no receipt. |
| **Success** | Primary: return completion rate 95%. Secondary: iGOV, DWR. Constraint: Xc FCO degradation for 3 Mx. |

### Opportunity (excerpt)

- E‑commerce returns TAM ~$800B GOV; return rates ~40% apparel, ~20% other retail.  
- Competitors: in-store, mail-back, or carrier pickup (often expensive, e.g. Nike $21, Amazon $7.99); Amazon sets bar (QR code, no box/labels).  
- DD opportunity: ultra-fast pickup (&lt;1 hr), affordable fee, reliable (no missed pickups, clear status).  
- Future: exchanges, try-before-you-buy, errands (dry cleaning, Amazon at UPS, 1P returns), DashPass benefit (e.g. 1 free Dx return/month).

### Approach – Riskiest hypotheses

1. Workable E2E with **99%** return completion.  
2. Cx willing to pay reasonable returns fee (path to VP neutrality).  
3. Product not doomed by fraud.

Cupcake: 3 Mx, subscale; blast radius limited; test fees, fraud guardrails, specs.

**E2E epic summary (from doc):**

- Cx sees ShopEx messaging (badges, banners).  
- Returns flow: “Go to store” vs “Dasher Doorstep Returns”; set expectations and fee.  
- Cx acknowledges item not used/damaged; warned about redelivery fee if Mx declines.  
- $4.99 fee (Parcel precedent $5; UXR $5–10).  
- Dx “Returns Pickup” task, fair pay, no confrontation.  
- Cx alerted when Dx en route (avoid missed handoff).  
- Handover: Dx scans barcode, photographs (inside box); barcode fail → stop; no Dx confrontation.  
- At store: Dx presents item + receipt barcode from app; same flow as Swipe and Unassign.  
- Happy path: return receipt, refund same day.  
- Unhappy path: explain why declined, redeliver to Cx ($4.99); Dx never holds item.

### Risks & mitigations (from doc)

| Risk | Type | Mitigation |
|------|------|------------|
| P0 bugs in Cx Returns flow | Dependency | — |
| Dx Returns can’t scale (cost) | Economics | $4.99 fee; long-term batch with Rx delivery |
| Cx fraud (e.g. rocks in box) | Fraud | Photo inside box (“big brother” + paper trail); Mx adjudicates |
| Dx claims Mx accepted, keeps item | Fraud | Mark “accepted” only with photo of return receipt (OCR) + Mx geofence |
| Cx claims unfair decline / blames Dx | Sentiment | Set expectations: item unused/undamaged; Cx pays redelivery if declined |
| Dx↔Cx confrontation (e.g. barcode fail) | Sentiment | Dx doesn’t adjudicate; job is pickup + transport to Mx |
| No receipt blocks return | Experience | Cupcake Mx with 90%+ receipt coverage; option for Cx to use physical receipt |

---

## 4. Product Brief Review – Key Takeaways (Dec 10, 2025)

- **Reliability (product works)** is P0 — customers care most that their return gets processed. “Ultra fast doorstep returns” is less critical at the start.  
- **Refund outcomes** depend on merchant decisions; all declined items are returned to the customer initially. Dx’s role is **transport only**, not adjudicating the return.  
- **Taking photos of the inside of the box** is important for a paper trail when a return is denied due to fraud.

*Granola notes link:* [notes.granola.ai/t/f313ed78-2971-48cb-8a51-5eb98d542b0e](https://notes.granola.ai/t/f313ed78-2971-48cb-8a51-5eb98d542b0e)

---

## 5. Product Brief Review: Dx Doorstep Returns (Dec 17, 2025)

### Problem

- Customers often hesitate to buy retail on DoorDash because they worry that if the item doesn’t meet expectations, their only option is to go to the store to return it.  
- Only **~10%** of customers who start a return on DD complete it.  
- Weakens DD’s convenience value prop and suppresses conversion in apparel, electronics, beauty.

### Opportunity

- **Truly convenient returns:** Dasher picks up from doorstep and returns to merchant.  
- Differentiator and moat for retail; aligns with 2026 plans to add 60+ Retail merchants.

### Next steps (from Dec 4 thread)

- Product brief review by end of following Friday.  
- Design: Salonee and Yunyu start preliminary work.  
- Stakeholder meetings: Fraud (Andre/Seamus), Legal.  
- Working session: Tuesday/Wednesday for draft brief review.

---

## 6. Notes – Planning: Cx Returns EOY 360  
*Granola notes from planning meeting*

**Doc:** [Notes - planning: Cx returns EOY 360](https://docs.google.com/document/d/1C3-lmLgFs5KpVp86GC09uBiD2yHG1PAG7KdmvZ7ZGpM)  
**Author:** Seamus Creedon | **Dec 10, 2025**

**Attendees:** Andre Jacobovitz, Katie Tubbs, Seamus Creedon, Wendy Zhang.

**Meeting purpose:** Brief 2025 retro (shipped, metrics), 2026 goaling, product/ops improvements, how we’ll monitor.

### 2025 Returns retrospective (Granola notes)

- **M1 (Feb):** Return-to-card (vs store credit only); in-store barcode scanning; return gating (no M&I refund without physical return).  
- CNR savings significant; DWR dropped 20–25 pts to low 30s.  
- 4-day processing delay (Marqeta lag); then Marqeta data in 24H → ~2 days vs 4–5.  
- **Auto approval (Sept):** Instant refunds for qualifying returns; logic-based payout by return reason; requirements: low-risk Cx, transaction match, within 60 days.  
- DWR improved; financial impact unmeasured; Wendy investigating actual vs intended design.

### Merchant pick returns process

- Old Navy only live merchant; consumer experience same, barcode from merchant integration.  
- Backend manual: daily S3 flat files, LiveOps + Wendy/Juan case-by-case refunds; no automated pipeline.  
- American Eagle expected late Jan; needs scaling solution.

### 2026 planning framework

- Agenda: 2025 retro → 2026 goaling (product/ops, measurement).  
- Improvement buckets: Bugs (highest), Paper cuts (UX), Enhancements (e.g. Saloni’s designs).  
- Barcode capture: Gustavo’s work ~80% at some agents vs “abysmally bad” before.

### High Quality Returns Rate (HQRR)

- Composite metric for successful return experience.  
- Denominator: from return initiation vs actual item submission (decision: use **actual store submission**).  
- Excludes M&I shopping/button exploration; excludes unwillingness to visit store.  
- Factors considered: money back in 48H, no support escalation, complete process.  
- Katie tracking Cx completion rate separately as input.

---

## 7. Weekly Sync: Returns Pod

**Doc:** [Weekly Sync: Returns Pod](https://docs.google.com/document/d/1BPvLHz0tiFsKPH4GK4F7fBrFNwQG_N4ooMkH3rlGHFs)  
**Author:** Andre Jacobovitz | **Last updated:** Feb 15, 2026  

*(No body content retrieved; link kept for your Returns folder.)*

---

## 8. Fraud <> Doorstep Returns 2026

**Doc:** [Notes - Fraud <> Doorstep Returns 2026](https://docs.google.com/document/d/1dKpbvBtXXJBqHRT-yVsU55GHnjh7aR7VsfM7el4GLxM)  
*(Content not retrieved – permission denied or private. Include manually if you have access.)*

---

## Source Links

### Granola / Drive docs (Returns folder)

- [Working Session: Dx Doorstep Returns](https://docs.google.com/document/d/1JtIfSpMbpQgMSrfoKtTSCBtE1EuLPF-rGcRhMXV0-7Q)  
- [Product Brief: Dx Doorstep Returns](https://docs.google.com/document/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg)  
- [Notes - planning: Cx returns EOY 360](https://docs.google.com/document/d/1C3-lmLgFs5KpVp86GC09uBiD2yHG1PAG7KdmvZ7ZGpM)  
- [Weekly Sync: Returns Pod](https://docs.google.com/document/d/1BPvLHz0tiFsKPH4GK4F7fBrFNwQG_N4ooMkH3rlGHFs)  
- [Notes - Fraud <> Doorstep Returns 2026](https://docs.google.com/document/d/1dKpbvBtXXJBqHRT-yVsU55GHnjh7aR7VsfM7el4GLxM) (link only; content not pulled)

### Slack threads

- [Slack – Dx Doorstep Returns working session (Dec 4, 2025)](https://doordash.slack.com/archives/C09JUJ71FRV/p1764809261605739)  
- [Slack – Draft brief review & Granola notes (Dec 10, 2025)](https://doordash.slack.com/archives/C09AQN1D815/p1765933124979299)  
- [Slack – Product Brief Review (Dec 17, 2025)](https://doordash.slack.com/archives/C09JUJ71FRV/p1765374786792699)  

### Granola notes (direct)

- [Dec 10 product brief discussion](https://notes.granola.ai/t/f313ed78-2971-48cb-8a51-5eb98d542b0e)

---

*This file aggregates Granola meeting notes and Returns-related docs from your Returns folder. One doc (Fraud <> Doorstep Returns 2026) wasn’t accessible; add its content manually if you have it. For live transcripts, use the links above or search Granola for “Dx Doorstep Returns” and “returns product brief.”*
