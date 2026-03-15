# NV Returns: Flagship Program Review

**Initiative:** New Verticals Returns
**Reporting Period:** Q1 2026 (through Feb 19, 2026 IR)
**Last Updated:** March 2026

**Working Team:**
- **PM:** Andre Jacobovitz
- **S&O:** Seamus Creedon, Ria Thakkar
- **Design:** Salonee Gupta, Yunyu Zhou
- **Analytics:** Katie Tubbs, Xiaomeng Sun
- **Engineering:** Parth Pancholi, Gustavo Barbosa, Amit Yadav, James Lo
- **UXR:** Alexandra Albericci

**Reviewers:** Pritika Goyal, Yihan Tan, Jeremy Friedland, Elisabeth Sweeney, Thomas Stephens

---

## TLDR

- **NV Returns** is building the most well-known, reliable, and convenient returns experience in Retail e-commerce to drive iGOV in 2026.
- Today, only **24% of Cx know DD offers returns**, only **~30% of completed returns get refunded within 24 hours**, and only **~14% of Cx who initiate a return actually complete it**. All three metrics are far below industry benchmarks.
- We are executing across **three pillars**: Awareness (~20% eng), Cx Returns reliability (~30% eng), and **Dx Doorstep Returns** (~50% eng) -- our biggest bet, enabling Cx to return items without leaving home.
- **Biggest accomplishment this period:** P0 bug fixes shipped, Dx Returns M1 design review approved, and M1 eng development is underway targeting a late March / early April launch in the Tri-state area.
- **Biggest risk ahead:** ~80% of backend work for M1-M5 is throwaway (built on legacy systems); we need a clear path to Pedregal before scaling in H2. Additionally, the team is short-staffed on Android and iOS.

---

## Context: Why Returns Matters

DoorDash Retail grew **85% y/y to $2.1B GOV** in 2025 and is targeting **63% y/y growth to $3.4B GOV** in 2026. Returns is a critical trust lever for unlocking higher-consideration categories (apparel, electronics, beauty) where return rates reach 20-40%.

Today, the returns experience is broken across three dimensions:

1. **Awareness:** Only ~24% of DD Retail Cx know DD offers returns (vs. ~90% e-commerce benchmark).
2. **Reliability:** Return Success Rate is ~30% -- meaning only 30% of Cx who complete an in-store return get a refund approved within 24 hours. Root causes: only ~20% of returns are auto-approved via Red Card signals; ~50% of receipt uploads are rejected by the Fraud Queue; Fraud Queue SLA is up to 6 days.
3. **Convenience:** Only ~14% of Cx who initiate a return complete it in-store. Physically going to the store is the #1 barrier.

Voice of Customer reinforces urgency: *"I start checking for my refund the next day -- and if I don't have a refund in a week, I'd be pissed."* -- Chardonnay S., repeat Cx from Detroit.

The current manual Fraud Queue cannot handle the expected **36x volume increase** in 2026. Returns infrastructure must be rebuilt for scale.

---

## North Star

> "We will drive iGOV in 2026 by building the most well-known, reliable, and convenient returns experience in Retail e-commerce."

**Customer Outcomes by EOY 2026:**
- **[Awareness]** Cx knows DD offers returns if not satisfied
- **[Reliability]** Returning a retail item in-store is straightforward, reliable, and fast
- **[Convenience]** Cx can return or exchange items without leaving home

---

## Goals and Success Metrics

| OKR Metric | 2025 Exit | Current (QTD) | H1 Goal | EOY Goal | Status |
|---|---|---|---|---|---|
| Cx Awareness of Returns | 24% | 24% | 50% | 95% | On Track |
| Returns Initiation Rate | 1.9% | 2.0% | -- | 15-20% (industry) | -- |
| Return Success Rate | 31.5% | 29.6% | 41% | 54% | On Track |
| Return Payment Rate | 98.2% | 97.9% | 100% | 100% | On Track |
| Returns DWR | TBC | TBC | TBC | TBC | Not Started |
| Return Completion Rate | 14.6% | 13.7% | 23% | 52% (80% BHAG) | On Track |

**Note on the 54% Success Rate target:** Leadership has flagged that landing at 54% after a year of investment feels underwhelming. The 54% figure includes fraudulent submissions in the denominator. Filtering to legitimate customers should yield **90%+ approval within 24 hours** -- the bar we need to hit before a broad marketing campaign.

---

## Strategy: Three Pillars

**Portfolio Allocation:** ~50% Dx Returns | ~30% Cx Returns | ~20% Awareness

### Pillar 1 -- Awareness (~20% eng)
1. Make returns visible post-delivery (Order screen entry point)
2. Promote returns in ShopEx
3. Define DD-wide return policy

### Pillar 2 -- Cx Returns / Reliability (~30% eng)
1. Expand auto-approval to 100% of Red Card-processed returns
2. Remove receipt upload when auto-approval is detected
3. Replace Fraud Queue with OCR receipt review

**Target:** Return Success Rate from ~30% to 54% (90%+ for legitimate Cx).

### Pillar 3 -- Dx Doorstep Returns / Convenience (~50% eng)
Run **5 lightweight subscale tests (M1-M5)** in H1 to de-risk, then scale in H2.

| Milestone | Key Question | Target |
|---|---|---|
| **M1** | Can a lightweight Dx Returns experience "just work"? | Late Mar / Apr |
| **M2** | Can we implement fraud guardrails without killing sentiment? | May / Jun |
| **M3** | If Mx declines, what is the fair outcome? | Jun |
| **M4** | Can we mobilize Dx to meet ASAP ETAs? | H2 |
| **M5** | Are Cx willing to pay a sustainable fee? | H2 |

---

## Scope

### In Scope (M1)
- **Surfaces:** Cx App (return initiation + tracking) and Dx App (pickup + dropoff flow); iOS and Android
- **Submarkets:** Tri-state area (CT, NJ, NY); NYC and Seattle pending legal approval for Dx pay regulations
- **Mx Cohort:** All Retail Mx in target submarkets (~1.2k stores, ~600 orders/week estimated)
- **Cx Cohort:** All Cx excluding new accounts and CnR abuse-flagged accounts (~85% of NV Cx eligible)
- **Dx Cohort:** Dx with 5+ Retail orders in L30D with high quality ratings (top 9% of NV Dx)
- **Order Limits:** Items <$100 with a readable barcode; max 1 Dx Return/day per Cx; max 1/day per Dx
- **Cx Flow:** Choose items, select "Dasher pick-up" (vs. in-store), ASAP or scheduled, live tracking, refund confirmation
- **Dx Flow:** Accept return task, navigate to Cx, pick up item, navigate to Mx, barcode scan, staff review, receipt photo, payment confirmation
- **Unhappy Paths:** Cx no-show (half pay after 5-min timer), Mx decline (full pay, Cx still refunded), barcode scan failure (receipt photo fallback)

### Out of Scope (M2+)
- Multi-item returns from different orders in one trip
- Batch returns (multiple customers per route)
- Return labels for merchants requiring printed labels
- Automated receipt parsing / OCR (M2 fraud focus)
- In-app Dx-Cx chat
- Item verification photos at pickup (M2)
- AI-powered "Return Check" prototype (M2)

---

## Progress This Period

### Shipped
- **P0 Bug Fixes:** Code-complete on 20 P0 UX bugs in the returns flow (shipped Feb)
- **Returns Dashboard:** New Mode Analytics dashboard as central SOT for Retail Returns performance

### In Development
- **Cx Returns Cupcake (M0-M2):** Eng development underway; streamlines the existing in-store returns flow to meet the "cupcake bar"
- **Dx Returns M1:** Eng development underway targeting late March / early April launch
  - Design review approved (Cx App + Dx App Figma designs) with follow-ups
  - Tech: leveraging legacy alcohol returns flow (CreateReturnOrder()) for speed
- **Order Screen Entry Point:** "Start a Return" button shipping mid-March

### In Exploration
- **Expanding Auto-Approval:** Product brief ETA by end of February; working with CXI team to accelerate to Q1
- **Dx Returns M2 (Fraud Guardrails):** Product POV defined; Design kicking off in early March (Salonee Gupta, Yunyu Zhou)
- **"No More Receipt Uploads":** Targeted for IR deep dive; timeline May

### Not Started
- Returns in ShopEx (June)
- Dx Returns M3 -- Mx decline handling (June)
- Cx Returns Cupcake M3 -- barcode screen revamp (May)

---

## Current Status by Workstream

### Product
- Dx Returns M1 PRDs complete for both Cx App and Dx App
- Product brief for Doorstep Returns complete
- M2 fraud guardrails product POV defined; design principles for unhappy paths in progress
- Auto-approval product brief in draft

### Engineering
- 8 engineers across the pod (4 Cx App, 4 Dx App)
- **Cx Eng** (James Lo): Cx experience, return order preview, return order creation BE
- **Fulfillment Eng** (Amit Yadav): Dx returns experience, reverse fulfillment orchestration, financials
- M1 building on legacy Order Platform with Dx App BE on Pedregal stack (Task Service + Mosaic + PG); CnR for payouts; DIP/OTS for tracking
- HLD completed January 2026; tech doc and engineering tradeoff analysis complete
- All M1 platform dependencies approved except **Dx Pay** (under review -- exploring pay calculator for dashers)
- **Resourcing gap:** Short-staffed on Android (need 1 Android Engineer); delayed iOS Dx App timeline (need ~3 weeks of iOS staffing)

### Design / UX
- Dx Returns M1 Figma designs approved with follow-ups
- M2 fraud guardrail designs kicking off early March
- Cx Returns Cupcake designs in development

### Analytics / Experimentation
- Returns dashboard (Mode) built and serving as central SOT
- UXR survey established 24% Cx awareness baseline
- Working to identify payment system owner for the 2-3% refund gap
- Need to break out Return Completion Rate between Dx and Cx channels

### Ops / Launch Readiness
- Barcode scanning to be tested with partner merchants pre-launch
- Support team training on return escalation procedures required before M1 launch
- Dx training materials need to be created and distributed
- Legal approval pending for NYC/Seattle Dx pay regulations

---

## Technical Architecture

### Current State: No Reverse Logistics Platform

DoorDash has **no reverse logistics platform today**. Existing return flows (alcohol returns, parcel returns) are Dasher-initiated point solutions bolted onto the Order Platform and forward logistics infrastructure:

- Returns are modeled as **orders with swapped addresses** -- not as first-class entities. There is no way to track return lifecycle, custody state, or per-item status independently.
- The existing `CreateReturnOrder()` API only supports age-restricted items (alcohol) and full-package returns (parcels). Item-level selection for retail items is not supported.
- Refunds are **decoupled from physical custody** -- money moves regardless of completion. This is acceptable at low-volume alcohol scale but catastrophic for high-volume retail.
- No customer-initiated return flows exist. No Task Framework integration for returns.

### M1 Architecture (Cupcake -- Interim State)

M1 extends the legacy Order Platform with a new return type `RETURN_TYPE_V2_RETAIL` as the common thread across all stacks:

**Cx App:**
- New return cart experience (item selection + reason), preview order (return fee, availability windows, refund amount), and live order tracking
- `PreviewReturnOrder` (new API) -> address swap, `GetDeliveryOptions` from RFS, `createOrderResolution` from CnR for estimated refund
- `CreateReturnOrder` (extended API) -> builds retail return cart, finalizes quote with flat ReturnFee, auto-assigns Dx (ASAP)

**Dx App:**
- Backend adopts **Pedregal stack** (Task Service + Mosaic workflow + PG), while the client model remains Delivery-based Fulfillment (`delivery_uuid`). BE resolves `delivery_uuid` to `task_group_uuid` mapping.
- Nexus and OnADash are **not used in M1** (available late Q2 for M2+).

**Fulfillment:** RFS, Delivery Platform, and Assignment Service. ASAP instant auto-assignment to a cohort of trusted Dashers.

**Refund:** CnR (Credit and Refund) platform -- `createOrderResolution` at preview, `acceptOrderResolution` at dropoff to trigger refund. AdjustOrder approach was rejected because it operates in short time windows between payment auth and capture and has unknown auditing repercussions.

**Order Tracking:** New DIP (Delivery Intelligence Platform) event categories power OTS (Order Tracking Service):
- `DOORSTEP_RETURN_ORDER_CREATED`, `DOORSTEP_RETURN_DASHER_ASSIGNED`, `DOORSTEP_RETURN_DASHER_ARRIVING_FOR_PICKUP`, `DOORSTEP_RETURN_DASHER_PICKED_UP`, `DOORSTEP_RETURN_DASHER_APPROACHING_STORE`, `DOORSTEP_RETURN_DASHER_ARRIVED_AT_STORE`, `DOORSTEP_RETURN_COMPLETE`, `DOORSTEP_RETURN_REFUND_ISSUED`

### Future State: Reverse Logistics Platform (RLP) on Pedregal

A unified Reverse Logistics Platform will serve as foundational infrastructure for all reverse-flow use cases: Returns, Exchanges, Try-Before-You-Buy (TBYB), and DashPass Errands.

**Four Core Architecture Principles:**

1. **First-Class Domain Modeling:** `ConsumerReturn` (top-level entity) containing multiple `ItemReturn` entries with item-level tracking. Multi-merchant, multi-order consolidation. SuperOrder compatible.

2. **Fulfillment as Abstraction Layer:** Task Framework native with new task types (`PICKUP_FROM_CUSTOMER`, `DROPOFF_AT_MERCHANT`), reverse fulfillment taskgroups, cross-batching with forward deliveries, effort-based Dx pay.

3. **Centralized Platform, Incremental Use Cases:** One platform owns reverse logistics APIs and orchestration. Each use case extends the core without duplicative infrastructure.

4. **Chain-of-Custody Financial Compliance:** State machine (INITIATED -> PICKED_UP -> IN_TRANSIT -> DELIVERED -> PROCESSED -> DISPUTED) ties refunds to physical custody transitions. Fraud integration at each custody checkpoint.

**Fraud Integration:** Three checkpoint stages -- Return Initiation, Refund Issuance, Chain of Custody Shift -- with fraud evaluators (`cnr_reputation`, `order_problem`, `payment_risk`, `courier_pick_up`, `courier_drop_off`) and a new proposed `BlockReturnEligibilityEffect`.

**Money Movement (per use case):**
- **Returns:** Refund at `DASHER_PICKUP_CONFIRMED` (with fraud gate) for trusted consumers; provisional credit at pickup settling at merchant inspection for higher-risk cases
- **Exchanges:** Auth hold at initiation; neither leg settles independently
- **TBYB:** Hold at delivery, released if returned in window, converted to charge if expired

### RLP Implementation Roadmap

| Phase | Timeline | Description |
|---|---|---|
| **Phase 0:** Experimental Validation | Q1 2026 | Legacy-based cupcake to validate demand and gather learnings |
| **Phase 1:** Doorstep Returns MVP on Pedregal | Q2 2026 | Build RLP foundations; new Pedregal service with APIs; hybrid mode with legacy shim |
| **Phase 2:** Full Feature Rollout | Q3 2026 | Money movement redesign, fraud integration, expanded features |
| **Phase 3:** Exchanges | Q4 2026 | Linked forward + reverse order orchestration |
| **Phase 4:** TBYB + Errands | 2027+ | Deferred payment, general-purpose errands |

**Volume Estimates:** Doorstep Returns 70-80% of traffic (Q2+Q3 2026), Exchanges 15-20% (2027), TBYB 5-10% (2027).

### Key Systems

| Service | Role |
|---|---|
| Order Service / Order Platform | PreviewReturnOrder, CreateReturnOrder APIs |
| Retail Fulfillment Service (RFS) | Delivery options and windows |
| Delivery Platform | Fulfillment execution; Kafka events |
| CnR (Credit and Refund) | Consumer payout, refund calculation |
| DIP / OTS | Order tracking events and consumer-facing tracking |
| Task Service + Mosaic + PG | Pedregal task management (Dx App M1 BE) |
| Marqeta | Red Card payment processing |
| Fraud Domain | Checkpoint-based risk evaluation |
| MFS (Merchant Finance Service) | Merchant payout |
| Logistics Pay Service | Dasher pay |

---

## Key Decisions and Tradeoffs

### Legacy vs. Pedregal: Build M1-M5 on Legacy for Speed
**Decision:** Build the first five milestones on existing legacy systems rather than waiting for Pedregal-native infrastructure.

**Rationale:** Dx Returns is a risky bet with unknowns -- fraud rates, completion rates, unit economics, and merchant variance are all unvalidated. The team needs to validate product hypotheses quickly. A Pedregal-native build would push delivery from end-of-April to Q4 2026 (~40-60+ weeks).

**Cost:** ~50% of FE and ~80% of BE work is throwaway. Breakdown:

| Area | Throwaway Effort | Why Throwaway |
|---|---|---|
| Foundational Modeling ("Return as an Order") | ~10 weeks | RLP will introduce first-class Return entities; order-based modeling deprecated |
| Dx Pay Setup & Assignment | ~4 weeks | Pay model and assignment logic need re-integration with Pedregal abstractions |
| Dx App Changes | ~18 weeks | Ideal approach is Mosaic, PG, OnADash; existing Delivery model / Foundry will be deprecated |
| Cx App Changes | ~12 weeks of ~34 weeks total | Capabilities don't exist in Pedregal yet; migration cost to accelerate to Q2 vs Q3 |
| Platform Changes | ~10 weeks | Part of foundational modeling overhaul |

**Path Forward:** Build Reverse Logistics Platform on Pedregal in Q2-Q3 2026, informed by M1-M5 learnings. Hybrid mode with shim layer during migration. Shim layer removed as partners complete migration.

### CnR over AdjustOrder for Refunds
**Decision:** Use CnR (Credit and Refund) platform for refund processing rather than AdjustOrder.

**Rationale:** CnR is conceptually cleaner -- tracks refunds separately without updating the original order. AdjustOrder operates in short time windows between payment auth and capture, and updating a completed order has unknown auditing repercussions. CnR also aligns with the existing Cx retail return (in-store) flow.

### Fraud Strategy: Cohort Gating (M1) then In-Product Guardrails (M2)
**Decision:** Launch M1 with lightweight cohort restrictions only (no in-product fraud checks). Layer in barcode scanning, photo documentation, OCR receipt verification, and geofencing in M2.

**Rationale:** Separating "does the experience work?" (M1) from "can we prevent fraud?" (M2) keeps each milestone focused and learnable. M1 cohort restrictions (high-trust Cx/Dx, <$100 items, 1/day limits) contain blast radius.

### Dx Never Makes Judgment Calls
**Decision:** The Dx App governs all decisions. Dashers are logistics operators, not loss-prevention officers.

**Rationale:** De-escalation over confrontation. If a return is declined, the system blames "DoorDash system limitations" or "merchant decision" -- never the Dasher. This protects Dx safety and Cx trust.

### Cx Refunded Even if Mx Declines (M1)
**Decision:** In M1, Cx receives a refund regardless of whether the merchant accepts the return.

**Rationale:** This de-risks the Cx experience for M1 validation. At scale, refunds will be tied to physical custody via chain-of-custody state machine. Sustainable outcome handling (redelivery to Cx, Cx pickup at Mx, DD absorbs cost for DashPass whales) will be tested in M3.

### ASAP Assignment over Pickup Window; Flat Fee over Dynamic Pricing
**Decision:** Use ASAP instant auto-assignment and flat return fee rather than scheduled pickup windows and dynamic pricing.

**Rationale:** Simplifies the M1 implementation. Pickup window was considered for Dasher cohort control but rejected. Dynamic pricing via GenerateOrderQuote was rejected in favor of a flat ReturnFee for simplicity.

---

## Fraud Mitigation

### Identified Fraud Vectors
| Likelihood | Vector |
|---|---|
| High | Cx returns used/damaged item; Dx falsely claims Mx accepted and keeps item; Dx falsely claims Mx declined and keeps item |
| Medium | Cx returns different item ("The Switcharoo"); Cx returns incomplete item; Dx refunds to personal card |
| Low | Cx returns non-returnable item; Dx damages/loses item in transit |

### Mitigation Tenets
1. **Minimize friction for good actors** -- risk-based, not blanket friction
2. **App governs, Dx executes** -- system-driven decisions, not Dasher judgment
3. **De-escalation over confrontation** -- Dashers never confront customers
4. **Every handoff leaves a trail** -- photos at each critical moment
5. **Financial signals close the loop** -- Red Card swipe confirms refund

### M1 Guardrails (Lightweight)
- Exclude Dx with <5 Retail orders or flagged for fraud
- Exclude new Cx accounts and risk-flagged Cx (CnR abuse segments)
- Items <$100 only; max 1 return/day per Cx and per Dx

### M2 Guardrails (In-Product, Targeting June)
- Cx checkbox acknowledgment of item condition at request time
- Dx photos of item at doorstep (inside and outside package)
- Dx barcode scan at doorstep to validate correct item
- OCR (Microblink) on return receipt at Mx
- Geofence enforcement: Dx can only complete return actions inside Mx geofence
- Dx payment gated on confirmed Red Card refund
- If no Red Card refund detected, Fraud Associate reviews receipt photo

**M2 Success Criteria:** Fraud costs <8% of GOV; Return Completion Rate decline within acceptable range; Voice of Dx and Cx sentiment remains at least neutral.

---

## Risks, Blockers, and Dependencies

### Risk 1: Legacy Throwaway Work
- **Problem:** ~80% of BE and ~50% of FE work for M1-M5 is throwaway, totaling ~48 engineering weeks. Partner teams are resistant to additional legacy changes while mid-migration to Pedregal.
- **Mitigation:** Eng leads exploring ways to reduce pre-Pedregal effort. Rohit/Radhika sidebar on whether to push Pedregal team to adjust timelines. Long-term plan: build Reverse Logistics Platform on Pedregal in Q3.

### Risk 2: Engineering Resourcing Gaps
- **Problem:** Team is short-staffed on **Android** (cannot kick off Cx App changes) and **iOS** (Dx App M1 timeline delayed by ~3 weeks).
- **Mitigation:** Working with recruiting to accelerate Android pipeline. Need ~3 weeks of iOS staffing from another team.
- **Ask:** Help sourcing 1 Android Engineer and ~3 weeks of iOS capacity.

### Risk 3: Fraud Queue Cannot Scale
- **Problem:** 81% of returns currently go through manual fraud team review. With 36x volume increase expected in 2026, the Fraud Queue will be overwhelmed. Current SLA is up to 6 days.
- **Mitigation:** M2 fraud guardrails (barcode, photos, OCR, geofencing) will shift verification to in-product. Expanding auto-approval to eliminate receipt uploads for Red Card-confirmed returns. AI-powered "Return Check" prototype in exploration.

### Risk 4: Payment Gap
- **Problem:** 2-3% of approved returns are not receiving refunds. Payment system ownership is unclear (spans Marqeta 67%, Stripe 17%, Braintree 16%).
- **Mitigation:** Katie Tubbs reaching out to Fraud Eng; James Lo connecting with payments team to identify correct owner.

### Risk 5: Merchant-Specific Approval Rate Variance
- **Problem:** Approval rates vary dramatically -- Lowe's 78%, Best Buy 74%, but Five Below 16%, Michael's 12%. Low rates are likely caused by store-credit-only refund policies that enable "double-dip" fraud.
- **Mitigation:** Truth-seeking which Mx only provide store credit. Plan to exclude these Mx from Dx Returns M1.

### Risk 6: M2 Guardrail UX Friction
- **Problem:** Multiple photo requirements (3-4 per return) may cause high Dx abandonment. OCR false negatives block legitimate returns; false positives open fraud vectors.
- **Mitigation:** UXR to inform photo requirements approach. M2 will be validated at subscale before broader rollout.

### Risk 7: Dx App Platform Stability Unproven
- **Problem:** Dx App Platform is "Ready to onboard" but has no proven stability -- first use cases onboarded in March. Figma designs are not aligned with Nexus vision per RFC review with Dx App Platform, requiring revision.
- **Mitigation:** M1 uses Pedregal stack for Dx App BE (Task Service + Mosaic + PG) while keeping client on legacy Delivery model. Full Nexus adoption deferred to M2+.

### Risk 8: Pedregal Partner Readiness for Phase 1
- **Problem:** Most Pedregal partners (CnR, Pay-In/Pay-Out, Dx Assignment, Nexus Task Offer, Task Platform) target end of H1 for availability with no proven stability yet. Building on legacy is "organizationally and technically untenable" per platform guidance, but Pedregal is not yet proven.
- **Mitigation:** Hybrid architecture with shim layer for legacy integration during migration window. Shim removed as partners migrate.

### Dependencies

| Dependency | M1 Status | Pedregal Availability | Proven Stability |
|---|---|---|---|
| Order Platform | Approved | Currently supporting | N/A |
| Dx App Platform | Approved | Ready to onboard | **No** (first use cases Mar) |
| CnR (payouts) | Approved | End of H1 | N/A (shim to legacy) |
| Redcar / Marqeta | Approved | -- | -- |
| Mx Payout | Approved | -- | -- |
| Dx Assignment | Approved | End of H1 | N/A |
| Task Platform | -- | End of H1 | -- |
| Nexus Task Offer | -- | End of H1 | N/A |
| Pay-In / Pay-Out | -- | End of H1 | N/A |
| **Dx Pay** | **Under Review** | -- | -- |
| Legal (NYC/Seattle) | **Pending** | -- | -- |

---

## H1 2026 Roadmap

| Initiative | ETA | Status | Notes |
|---|---|---|---|
| Fix P0 Cx App Returns Bugs | Feb | **Shipped** | 20 P0 bugs resolved |
| Order Screen Returns Entry Point | Mar | In Development | "Start a Return" button shipping mid-March |
| Streamline Help Menu Flow | Apr | Design Review | Async design approval by EOM |
| Cx Returns Cupcake (M0-M2) | Apr | In Development | Eng development underway |
| Dx Returns M1 | Late Mar / Apr | In Development | Eng development underway; Tri-state launch |
| Expanding Auto-Approval | Apr | Exploration | Product brief ETA by EOM Feb |
| Cx Returns Cupcake M3 (Barcode Revamp) | May | Not Started | -- |
| "No More Receipt Uploads" | May | Exploration | IR deep dive topic |
| Dx Returns M2 (Fraud Guardrails) | Jun | Exploration | Design kick-off early March |
| Returns in ShopEx | Jun | Not Started | -- |
| Dx Returns M3 (Mx Decline Handling) | Jun | Not Started | -- |

### H2 2026 and Beyond
- Build Reverse Logistics Platform on Pedregal (Q3) -- foundation for Returns, Exchanges, Try-Before-You-Buy, DashPass Errands
- Scale Dx Returns to all Retail Mx
- High-Craft Cx Returns Flow (Q3)
- Barcode coverage expansion from ~85% to ~95% (Q2)
- **Scale target:** Black Friday 2026
- **Stretch:** Super Bowl commercial February 2027

---

## Impact / Expected Impact

### 2025 Accomplishments
- Returns DWR: **+13pp** absolute (55% to 68%)
- Return Completion Rate: **+3pp** absolute (11% to 14%)
- Launched "Returns M1" (refund to original payment) and "Auto-approval" for ~20% of orders

### 2026 Expected Impact
- **Cx Awareness:** 24% --> 95% (enables marketing campaign once experience is best-in-class)
- **Return Completion Rate:** 14% --> 52% EOY (80% BHAG) -- Dx Doorstep Returns expected to be the primary driver
- **Return Success Rate:** 30% --> 54% blended (90%+ for legitimate Cx once fraud is filtered)
- **Retail Trust Unlock:** Cx who make premium basket purchases (item >= $66 or basket >= $125) show +7.1pp retention lift and +$29.7 higher return AOV. A reliable returns experience is critical to unlocking these purchases.
- **iGOV and Retention:** Returns roadmap expected to have outsized impact on retail retention and iGOV; long-term holdout planned post-Cx Returns Cupcake launch to measure

### Dx Returns M1 Exit Criteria
- 80% Return Completion Rate (vs. ~14% for Cx in-store returns)
- <5% Cx no-show rate
- <10% Mx decline rate
- 95% of Cx report the experience as trustworthy (Voice of Cx)

---

## Key Learnings

- **Voice of Customer:** Speed of refund is P0. Anything >24 hours leaves a bad taste.
- **IRL Testing (CT):** At DSG and THD, cashiers only provided store credit (not original Red Card refund). At Michael's and Five Below, cashiers refund to a card presented by Cx -- indicating policy heterogeneity across Mx.
- **Package Pickup (sunsetted Jun 2025):** Cx prefer ASAP pickup; 1/3 of cancellations came from ETA disconnects; contactless pickup created a fraud loophole.
- **Wolt Pilot (Tel Aviv):** Live with Mx-paid model; expanding to 5 countries in Feb/Mar 2026. Evaluating whether Wolt's Mx-paid model vs. DD's Cx-paid model creates an opportunity to share infrastructure and avoid building twice.
- **Competitor Intel:** Instacart does not provide digital receipt copies (uses "IC receipt" not accepted by cashiers). Amazon and Nike offer doorstep pickup at $7.99-$21 with clunky experiences.

---

## Next Steps

1. **Ship Dx Returns M1** in Tri-state area (late March / early April)
2. **Ship Order Screen entry point** (mid-March)
3. **Secure Android and iOS staffing** to unblock Cx App changes and stay on M1 timeline
4. **Kick off M2 fraud guardrail designs** (Salonee + Yunyu, early March)
5. **Finalize auto-approval product brief** and accelerate to Q1 with CXI team
6. **Define product principles for unhappy paths** (M2/M3) per Yihan's recommendation
7. **Truth-seek Mx store-credit policies** and exclude problematic Mx from M1
8. **Resolve Dx Pay dependency** -- finalize pay calculator for return tasks
9. **Develop clear POV on Wolt model** (Mx-paid vs. Cx-paid) ahead of H2

---

## Open Questions / Asks

1. **Resourcing Ask:** Need 1 Android Engineer (recruiting pipeline) and ~3 weeks of iOS capacity to stay on M1 timeline.
2. **Pedregal Alignment:** How aggressively should we push the Pedregal team to adjust timelines so we can reduce throwaway work? Exploring whether to build directly on Pedregal for some workstreams.
3. **EoJune Bar:** Leadership asked: *"What do we need to do to say by end of June: 'Cx Returns at DD just works' + 'We are piloting doorstep returns'?"* -- Andre reverting with a POV.
4. **Success Rate Target:** 54% blended feels underwhelming after a year of work. Do we need a higher bar (e.g., 90%+ for legitimate Cx) as the public-facing target before launching the marketing campaign?
5. **Wolt Coordination:** Can we leverage Wolt's infrastructure to avoid building twice? Jeremy Friedland raised this in the Feb 19 IR.
6. **Payment Gap Resolution:** Who owns the 2-3% of approved returns where Cx are not receiving refunds? Katie and James are investigating.

---

## References

**Initiative Reviews:**
- NV Returns Initiative Review (Feb 19, 2026)
- NV Returns Initiative Review (Jan 22, 2026)

**Product Documents:**
- Dx Doorstep Returns Product Brief
- PRD: Dx Doorstep Returns M1 (Cx App)
- PRD: Dx Doorstep Returns M1 (Dx App)
- Primer: Dx Returns and Fraud
- PRISM Returns Prototype Spec
- Milestones: Dx Returns M1-M5
- 2026 Q1 In-Person New Verticals Review

**Technical Documents:**
- Dx Doorstep Returns Tech Doc (M1 implementation spec)
- Dx Returns Engineering Tradeoff (throwaway work analysis)
- NV Cx & Dx Returns + RL Tech Strategy (architecture and roadmap)
- Reverse Logistics Platform: Technical Vision & Roadmap (RLP HLD)
