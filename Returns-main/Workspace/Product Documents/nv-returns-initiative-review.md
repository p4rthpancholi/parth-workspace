# NV Returns Initiative Review
Source: https://docs.google.com/document/d/12-6QSuOZmwwmUM9z4yfmLWbBU6HGBcmDmlK97Q5QLI4
Last Updated: 2026-02-15
Author: Andre Jacobovitz

## Today's IR

## NV Returns Initiative Review

### DRIs
- PM: Andre Jacobovitz
- S&O: Seamus Creedon, Ria Thakkar
- Design: Salonee Gupta, Yunyu Zhou
- Ax: Katie Tubbs, Xiaomeng Sun
- Eng: Parth Pancholi, Gustavo Barbosa, Amit Yadav, James Lo

Link to previous NV Returns IRs  
Feb 19, 2026

## Today's Agenda
1. [Inform] Returns OKR Progress
2. [Seeking Feedback] Strategy: M2 + M3 for Dx Returns
3. [Seeking Feedback] Strategy: Auto-Approval
4. [Inform] Tech Strategy for Dx Returns M1
5. [Inform] Appendix: Execution Tracker

## 1/ [Inform] Returns OKR Progress

### 2026 OKRs

Pillar 1 [Awareness]: As a Cx, I know DD offers returns in case I’m not satisfied with my order
- [P1] Retail Cx Awareness of Returns (% of DD Retail Cx surveyed by UXR who are aware DD offers returns), 24%, 24%, 50%, 95%, "On Track. Since the last IR, we started executing on our strategy to drive awareness of returns (see more below in deep dive 1). Side-note: Following a UXR survey, we are starting 2026 with 24% Cx awareness of returns."
- [P1] Returns Initiation Rate (# of initiated returns) / (# of returns eligible orders), 1.9%, 1.7%, 4%, 15%

Pillar 2 [Cx Returns]: As a Cx, going to the store to return an item I purchased on DD is reliable, fast, and fair
- [P0] Return Success Rate (# Refunds issued in 24 hrs) / (# of Completed returns), 31.5%, 30.7%, 41%, 47%, "Not Started. Of all completed returns, 1/ 22% are auto-approved right after CX uploads receipt, 2/ 33% are manually approved after fraud review in 1-4 days, and 3/ 45% are rejected after fraud review. Of those rejected returns, ~30% are due to other refund methods (in-store credit, personal card). At the next IR on 2/18, we will deep dive on our path to improving the Return Success Rate."
- [P1] Return Payment Rate (# Refunds issued) / (# of Approved returns), 98.2%, 98.3%, 100%, 100%, "On Track. We are working with the Fraud team to confirm and root cause payment gaps."
- [P1] Returns DWR (# Positive DWR survey responses) / (# Returns DWR survey responses), TBC, TBC, TBC, TBC, "Not Started. We are truth-seeking in which return resolution scenarios Cx are prompted with a DWR survey. We need to trigger DWR for all return resolution scenarios, and then baseline and goal ourselves (ETA: EOQ1)."

Pillar 3 [Dx Returns]: As a Cx, I trust Dx to pick up my return from my doorstep, and return it to the store for me
- [P0] Return Completion Rate (# of Completed returns) / (# of Initiated returns) *Completed return = receipt upload, 14.6%, 13.9%, 23%, 52% (80% BHAG), "On Track. Since the last IR, we are 1/ code complete on 20 P0 UX bugs in the returns flow, and 2/ got design review approval (pending follow-ups) for Dx Returns M1 (Cx App, Dx App)."

## 2/ [Seeking Feedback] Strategy: M2 + M3 for Dx Returns

### 1. Context
- With M1 designs approved, we want to get ahead of defining M2 and M3
- Design is slated to get started in March

### 2. M2: Mitigating Fraud
- Problem Statement: Dx Returns has obvious fraud vectors that bad-actor Cx and Dx can exploit, driving fraud losses that could render the product financially unsustainable.
- Fraud Vectors (working team):

Cx or Dx, Fraud Vector, Scenario, Fun AI representation  
Cx, Returns a different item than originally purchased (item substitution). "A sealed iPad box sitting on a doorstep, opened to reveal a stack of rocks wrapped in newspaper inside instead of the tablet."  
Cx, Returns a used or damaged item while claiming it is new. "A pair of white sneakers with visible dirt and creases placed back in a clean shoe box with tags loosely tucked inside."  
Cx, Returns an incomplete item missing key components. "An open electronics box with the main device inside but missing the charging cable and accessories."  
Cx, Attempts to return a non-returnable or out-of-policy item.  
Dx, Keeps the item and falsely reports a successful dropoff.  
Dx, Fails barcode validation and colludes with Cx.  
Dx, Damages or loses the item in transit and blames the Mx.  

Cx Fraud: Dx Returns enables bad actor Cx to attempt to bad faith return  
Dx Fraud:

Cx or Dx, Fraud Vector  
Cx, Cx returns a different item or places rocks inside the box  
Cx, Cx tried to return a used item, and blames Mx for decline  
Dx, Keeps the item and falsely reports a successful dropoff  
Dx, Fails barcode validation and colludes with Cx  
Dx, Damages or loses the item in transit and blames the Mx  

Risky Hypothesis: We can materially reduce Cx/Dx fraud risk through lightweight chain-of-custody signals (photos + barcode scans) without meaningfully hurting completion rate or Cx/Dx sentiment.

## 5/ Appendix: H1-2026 Roadmap Tracker

### H1-2026 Initiatives (Big Swing = ⚾)

Pillar 1 [Awareness]: As a Cx, I know DD offers returns in case I’m not satisfied with my order  
Increase returns viz in Order screen, Feb, +X% Cx Return Awareness, In Development, "Fixed Android bug where Start a Return button was hidden under a dropdown in order detail screen. Fix hits prod 2/16."  
Streamline Help menu flow, Mar, +X% Cx Return Awareness, In Development, "Updated Help flow issue categories for retail orders to be retail native (e.g. previously there was overcooked etc)."  
Post-order push notifications for Returns, Q2, +X% Cx Return Awareness, Not Started

Pillar 2 [Cx Returns]: As a Cx, going to the store to return an item I purchased on DD is reliable, fast, and fair  
Cx Returns Cupcake, Q1/Q2, +% Return Completion Rate +% DWR, In Development, "Identified ~20 P0 UX bugs spanning UX glitches, dead-ends, and extra screens (see list). Fixes code complete by EOW; hits prod mid-Feb."  
Streamline fraud review tank processing, Q2, +% Return Completion Rate, Exploration, Deep Dive Topic for next IR  
Project "No more receipt uploads" ⚾, Q2/Q3, +% Return Completion Rate, Not Started, Product Brief ETA: Mar

Pillar 3 [Dx Returns]: As a Cx, I trust Dx to pick up my return from my doorstep, and return it to the store for me  
Dx Returns M1-M5 ⚾, Q1/Q2, +% Return Completion Rate, Design Review, "Design approval (pending follow-ups) for Dx Returns M1 spanning Cx app and Dx app. Tracking for early Apr launch."

## Past IRs

### Feb 5, 2026

Discussion Topics
- On the awareness roadmap, should we prioritize shopex over post-order vs push-notification?
- Related: Timing of awareness vs product improvements
- Sequencing: Make sure we have a product that works, then give Cx a channel to escalate, then we can shout from the rooftops and work discoverability. Within this, visibility is first, then post-order push notifications.
- Post-checkout push notifications are more powerful as a did you know / awareness play, not a please return this (i.e., in case of subs). Consider appending to existing comms.
- How involved is the Fraud team in this workstream?
- AI: Kickoff call with fraud S&O and product to share context.
- AI: Consider how to build trust between Cx and Dx in the handoff - how can we mitigate risk in the chain of liability.

Today's Agenda
1. [Seeking Feedback] Reframing the 2026 Returns Strategy
2. [Inform] Returns OKR Progress
3. [Seeking Feedback] Strategy: Driving Cx Awareness of Returns
4. [Seeking Alignment] Building the Cx Returns Cupcake
5. [Inform] Appendix: Execution Tracker

## 1/ [Seeking Feedback] Reframing the 2026 Returns Strategy

TLDR
- We propose reframing our 2026 strategy to solve the 3 biggest Cx returns problems:
  1/ [Awareness] only 25% of Retail Cx are aware DD has returns
  2/ [Cx returns] only 35% of completed in-store returns get refunded within 24hrs
  3/ [Dx Returns] only 15% of Cx who initiate a return end-up completing it in-store.
- We will invest at least ~50% of our 2026 eng bandwidth on Dx Returns - mostly because we acknowledge that Dx Returns is a risky thesis, so we want to learn and validate this thesis as fast as we can.
- We are not leaving Cx returns high and dry - in 2026, we will uplevel the UX beyond cupcake, and tackle the 2 biggest points of friction: 1/ increase barcode coverage, and 2/ no longer require receipt uploads for all returns.
- Fraud costs will be our main check metric for Dx returns in 2026. Our strategy to mitigate fraud is 1/ only issuing Cx refunds after verifying item return with Mx (e.g., red card refund data or MxP Returns API) 2/ gating eligibility to high-trust Cx and Dx cohorts, and 3/ implementing E2E chain of custody documentation.

Context: at our last IR, we got 3 questions on our proposed strategy
- How are we differentiating our strategy between Cx Returns vs Dx Returns?
- Are we giving Cx Returns enough attention?
- What are we doing to drive Cx awareness of returns?

Proposal: Reframed 2026 Strategy  
Portfolio Strategy
- On Dx returns, we will allocate ~50% of eng since 1/ it requires non-trivial eng work, and 2/ we acknowledge it is a risky vector, so we want to learn + validate this thesis as super fast.
- On Cx returns, we will allocate ~30% of our eng to 1/ uplevel the UX to cupcake, and 2/ remove the 2 primary points of friction: orders without a receipt barcode + requiring Cx to upload a return receipt.
- On Awareness, we will allocate ~20% of eng to 1/ increase viz of returns post-order, 2/ shout out returns in the ShopEx, and 3/ define a DD-wide return policy. More on this strategy in the deep dive below.

Tackling Fraud
- Our strategy to mitigate fraud:
  1/ only issuing Cx refunds after verifying item return with Mx (e.g., red card refund data or MxP Returns API)
  2/ gating eligibility to high-trust Cx and Dx cohorts
  3/ implementing E2E chain of custody documentation through PIN handoffs and barcode validation.
- For Dx returns, we will monitor fraud loss and take a goal to keep it below 5% of the item value of Dx-returned items. Fraud loss is defined as where the Cx or Dx claim that the item was returned, but there was no corresponding Mx confirmation. In this case, we make the Cx whole and take the hit to our P&L.

H1-2026 Eng Gantt Chart
- The Returns pod currently has 8 engineers (4 in the Cx App, 4 in the Dx App)
- Portfolio split: 50% Dx Returns, 30% Cx Returns, 20% Awareness

Vector, Jan, Feb, Mar, Apr, May, Jun  
Awareness (~20%): Fix P0 UX Bugs, Order screen entry point, Help menu simplification, Post-order push notifications  
Cx Returns (~30%): Fix P0 UX bugs, Cx Returns Cupcake M1, Cx Returns Cupcake M2, Cx Returns Cupcake M3, Project "No more receipt uploads"  
Dx Returns (~50%): Dx Returns M1, Dx Returns M2, Dx Returns M3

## 2/ [Inform] Returns OKR Progress

TLDR
- We reframed the Returns OKRs to follow the aforementioned Returns Strategy — awareness (Pillar 1), a reliable self-service experience (Pillar 2), and Dasher-led returns (Pillar 3).
- Metrics are organized by the stage where they are most impacted, but intentionally reflect shared outcomes that improve as other pillars scale.
- We have a separate Returns Roadmap Execution Update section in the Appendix.
- New Returns dashboard: central SOT for Retail Returns performance across input and output metrics. Documentation available.
- Retention + iGOV: returns roadmap is expected to have outsized impact on retail retention and iGOV. After Cx Returns Cupcake launches, we will run a long-term holdout to measure retention + iGOV.

(The OKR table above is repeated in this section in the original doc.)

## 3/ [Seeking Feedback] Cx Awareness for Returns [Pillar 1: Awareness]

TLDR
- Per UXR, only ~25% of DD Retail Cx are aware DD offers returns for Retail orders.
- For the other ~75% Cx, if they are dissatisfied with their Retail order, they either churn silently or try their luck via the Help menu flow.
- Root causes: returns are not visible post-delivery, returns are barely mentioned in the ShopEx, and Cx are not familiar with DD's return policy.
- Strategy:
  1/ Make returns can-miss post-delivery
  2/ Shout about returns from the rooftops in the ShopEx
  3/ Define and inform Cx about a differentiating DD return policy
- Success metrics:
  1/ Cx awareness from 25% to 100%
  2/ Returns Initiation Rate from 2.2% to 15%
  3/ Retained GOV increase (as measured by long-term experiment holdouts)

Context: At our last IR, we were asked to share our POV on driving Cx awareness of returns.

Problem Statement
- Most Cx shopping Retail items on DD are not aware that DD offers returns. Most Cx who are not satisfied with their Retail order either:
  1/ suffer in silence and churn
  2/ try their luck through the Help menu flow in hopes of getting C&R
- Supporting data:
  - Per a UX survey of ~150 NV Cx, only ~24% of Retail Cx are aware/confident they can return items on DD (much lower than e-commerce benchmark of ~90%).
  - Cx initiate ~2K returns per day on DD, corresponding to a 2.2% Returns Initiation Rate - much lower than e-commerce benchmarks of ~15% and apparel ~40%.

Root Causes
- P0: Start a return entry point is super hard to find
  - No mention of returns in the Order Screen; Cx must dig to find the Start a return button.
- P0: In Help Menu, unclear what qualifies for returns
  - Unclear what type of post-order issues qualify for issue with items, problem with delivery, and return.
- P1: Returns eligibility are hard to find in the ShopEx
  - In store page, the returns banner is cryptic and not always the first banner; in PDP, return policy is not always shown and is below the fold.
- P2: Cx can’t easily find DD’s (or Mx’s) return policy
  - Cx must go off-app and dig through a long page on DD’s Help Menu.

2026 Strategy
- Increase Cx awareness through:
  1/ Post-order visibility: surface returns in Order screen, Help menu, and post-order push notifications
  2/ ShopEx visibility: communicate return eligibility in ShopEx (PDP, checkout)
  3/ Define DD Return policy: a DD-wide return policy as a core DD Retail promise

Cx Outcomes by EO2026
- As a Cx who is not satisfied with my DD order, I know where/how to easily start a return in the DD app
- As a Cx shopping a retail store on DD, I know about the store’s and item’s return eligibility
- As a Cx considering shopping retail on DD, I am aware about DD’s very fair returns policy

2026 KR Impact
- Cx awareness of returns (monthly Cx survey) from 24% to 95% (EOY)
- Returns Initiated Rate from 2.2% to 15% (EOY)
- Retained GOV increase of $XXMM (long-term holdouts)

2026 Roadmap
- H1-2026: Post Order Visibility
  - Returns entry point in Order Screen (Q1)
  - Streamline Help menu (Q1/Q2)
  - Post-order notifications on returns (Q2)
- H2-2026: ShopEx + Off-channel Visibility
  - Define DD-wide return policy (Q3)
  - Returns in Store Page, PDP, Checkout (Q3)
  - Returns feature in off-app channels (Q4)

## 4/ [Seeking Alignment] Building the Cx Returns Cupcake [Pillar 2: Cx Returns]

TLDR
- The current Cx Returns UX does not meet DD’s cupcake bar; it is a spartan experience and has ~20 P0 UX bugs, glitches, and dead-ends.
- Cupcake definition: a workable product that gets three jobs done:
  1/ I know where/how to start a return
  2/ I can complete the returns flow without a hitch
  3/ I know the status of my return
- Approach: Before launching Dx Returns in early April, we will:
  1/ Fix the P0 bugs
  2/ Increase returns viz in the Order + Help screens
  3/ Streamline the item selection screen in the returns flow
- Proposal: Due to eng resourcing constraints, finish the last part of the cupcake (revamping the barcode screen) by early May so Dx Returns M1 can launch early Apr.

Context
- The Cx Returns flow launched in H1-2025 does not meet cupcake bar; it contains UX bugs, glitches, and dead-ends.

Cupcake Definition
1/ As a Cx, I know where/how to start a return post-order  
2/ As a Cx, I can complete the returns flow without a hitch  
3/ As a Cx, once I complete a return in-store, I know the status of my return/refund

What we need to build
- M0: Fix the P0 UX bugs (see list in Cx Returns Roadmap)
- M1: Increase visibility of returns in the order screen and help menu
- M2: Streamline the returns flow screens
- M3: Revamp the barcode screen + trigger Cx comms when refund status changes

Execution Plan
- Before we ship Dx Returns in early Apr, we will ship M0, M1, and M2.
- Cx Returns M3 is a non-trivial eng effort (~4 eng weeks). Funding M3 before Dx Returns would punt Dx Returns M1 to early May.
- Proposal: ship Cx Returns Cupcake M3 in May (after Dx Returns in early May).

Early Mocks
- Increasing discoverability of returns in the Orders screen
- Fixing ~20 P0 UX bugs: glitches, dead-ends, and superfluous screens; streamlining the returns flow
- Revamping the barcode screen to better convey status; trigger comms (email, push notifications) on status

## Jan 22, 2026 (discussion list)

P0 (for live discussion)
- Adoption vs awareness KR metrics
- Prioritization of returns experience and discoverability
- What’s in scope for M1: basic build vs a high-craft returns flow
- What’s the difference between M1 and M2
- M1 - M5 Pedregal integration

AIs
- Automate returns discoverability surveys to get ongoing rate on overall returns awareness
- Align on P0s: fix Cx returns (bugs) first; review stack ranked priority in terms of Cx experience
- Andre Jacobovitz to share POV

## Inaugural Returns IR (2026)

Welcome to our inaugural Returns IR of 2026.

For today’s Returns IR, we’ll:
1/ ground NV leads + stakeholders with a quick Returns 2025 lookback + 2026 lookahead  
2/ share how we will track our 2026 progress  
3/ provide an update on our first big swing of 2026: Dx Returns M1 launching later this Q1

For future Returns IR:
1/ start with an update on our KRs  
2/ share deep-dives on ~2 Returns topics  
3/ provide an execution update on our 2026 Returns roadmap in the appendix

Table of Contents
1. Returns 2025 Lookback / 2026 Lookahead
2. Measuring Success in 2026
3. Update on Dx Returns M1
4. [Async] Appendix: 2026 Initiative Tracker

## 1/ Returns 2025 Lookback / 2026 Lookahead

DRIs: Seamus Creedon, Ria Thakkar, Wendy Zhang, Katie Tubbs, Andre Jacobovitz

TLDR
- Lookback on 2025 launches, impact, learnings
- Lookahead on 2026 Cx outcomes, strategy, big swings
- Summarized version of a longer detailed doc for stakeholders

### A/ 2025 Lookback
- Launches:
  - Returns M1: option to get refund to original payment
  - Auto-approval: auto-approved returns for high-trust Cx (~20% of orders)
- Not satisfied with 2025 launch velocity, product craft, KR impact; applied learnings to build 2026 plan.

2025 Impact
- Returns DWR: +13pp abs Q2 vs Q4 (55% to 68%)
- Return Completion Rate: +3pp abs Q2 vs Q4 (11% to 14%)

Learnings informing 2026 plans
- Cx still tell us that physically returning to the store is inconvenient; only 14% of Cx who start a return end up completing it in-store.
- Cx App Returns Flow needs to be faster, more accurate, and efficient. ~25% of initiated returns make it to first step; only 98.5% of approved returns get their refund.
- DD’s Cx Returns product is not well-known. Only ~2% of eligible DD retail orders have an associated return initiated by the Cx (vs ~15-20% benchmark).

### B/ 2026 Lookahead

North Star
- Cx do all retail shopping on DD because we offer the most convenient, reliable, fast, and fair returns experience in e-commerce.

2026 Customer Outcomes
- [P0] Convenience: returning takes minimal time, effort, planning (in-store or Dx pickup).
- [P1] Resolution: refund process is fast, accurate, efficient, fair.
- [P2] Adoption: Cx are aware, before and after purchase, that DD offers easy in-app returns.

2026 Product Strategy
- [P0] Build an ultraconvenient returns product: Dx Doorstep Returns.
- [P1] Build a high-craft, high-trust, ultra-fast returns flow.
- [P2] Shout returns from the rooftops in the ShopEx once experience is best-in-class.

2026 Product Big Swings
- Dx Doorstep Returns (Q1-Q4): Dx picks up and returns item to Mx.
- Expand Refunds Auto-Approval (Q1): expand auto-approval from ~20% to Y% without degrading fraud; expedite fraud queue processing.
- Barcode Coverage (Q2): increase returns barcode coverage from ~85% to ~95%.
- High-Craft Cx App Returns Flow (Q3): squash UX paper cuts, remove friction, increase transparency, elevate returns in ShopEx.

## 2/ Measuring Success

DRIs: Katie Tubbs, Ria Thakkar, Andre Jacobovitz

TLDR
- Key metrics to measure returns success throughout 2026.
- Other input metrics tracked internally; focus on outcome-focused KR metrics for goaling.
- Within 2 weeks, metrics will be operationalized, added to Curie, and visible in a returns dashboard.
- As Dx Doorstep returns kicks off later this quarter and designs finalize, we will provide Cx/Dx returns views to each metric.

KR Metric, Progress, Initiative Updates + Impact

Cx Outcome 1 [Convenience]
- [KR1] Return Completion Rate = (Cx-completed returns) / (Initiated returns)
- Status: On Track. Big swings: Dx returns, Barcode coverage. 2026 goals based on planned initiatives expected to reduce friction in Cx returns. H1 improvements expected to increase to ~23%, and additional ~30ppts from Dx returns in H2. EOY BHAG 80%; EOY goal 52% to be revisited after initial Dx tests in H2.

Q4-2025, Current, H1 Goal, EOY Goal  
14.1%, 14%, 23%, 52% (BHAG 80%)

Cx Outcome 2 [Satisfaction]
- [KR2] Return Success Rate = (# Refunds issued in 24 hrs) / (Cx-completed returns)
- Status: On Track. Big swings: Auto-approval. Align on goal after truth-seeking on auto-approval caps, rejection reasons (55%), and new fraud vectors from Dx returns. ETA: next IR 2/4.

Q4-2025, Current, H1 Goal, EOY Goal  
34.1%, 33.7%, TBC, TBC

- [KR3] Return Payment Rate = (# Refunds issued) / (Approved returns)
- Status: On Track. Plan to close gap to 100% in Q1; then track to ensure Cx receive refunds.

Q4-2025, Current, H1 Goal, EOY Goal  
98.4%, 99.2%, 100%, 100%

- [KR4] Returns DWR = (# Positive Returns DWR survey responses) / (# Returns DWR survey responses), only returns initiated through self-help
- Status: On Track. DWR survey appears only for help flow; cannot set goal until it surfaces for every return case. ETA for eng support: Feb. Re-baseline by late Feb.

Q4-2025, Current, H1 Goal, EOY Goal  
68.2%, 73.6%, TBC, TBC

Cx Outcome 3 [Adoption]
- [KR5] Return Initiation Rate = (Cx initiated returns / returns eligible orders)
- Status: On Track. Tracking metric with industry benchmarks; not intended to measure pod success. Expected to change as category mix evolves.

Q4-2025, Current, H1 Goal, Industry Benchmark  
1.9%, 1.7%, NA, 15-20%

## 3/ Update on Dx Returns M1

DRIs: Andre Jacobovitz, Parth Pancholi, Salonee Gupta, Amit Yadav, Yunyu Zhou, Ria Thakkar

TLDR
- Dx Returns Strategy: five subscale, lightweight tests in H1'26 to de-risk Dx Doorstep Returns before scaling.
- M1 Product Requirements: bare-bones, fee-based Dx Returns where Dx picks up from Cx doorstep, attempts in-store return, Cx refunded even if Mx declines (optimize reliability and trust).
- Success & Next Steps: M1 success if 80% return completion and 95% Cx trust sentiment. Target launch late March.

Recap: Dx Returns Strategy
- M1: Can a lightweight Dx Returns experience just work?
- M2: Can we implement guardrails that mitigate fraud and abuse?
- M3: If Mx declines the return, what is the fair outcome?
- M4: Can we mobilize Dx to Doorstep Returns tasks and meet ASAP ETAs?
- M5: Are Cx willing to pay a fee that makes this an efficient CPIGOV investment?

Learnings from similar efforts
- Package Pickup (sunset Jun 2025)
  - Learnings: Cx prefer ASAP pickup, but 1/3 cancels were ETA disconnects; open to most Dx without heavy training; contactless pickup created a fraud loophole.
  - Implications: ASAP pickup default + invest in NV-style tracking; no need to limit Dx to very high trust; avoid contactless pickup.
- Wolt Returns Pilot in Israel
  - Mx-Pick model where Mx pays return fee and uses Mx App to confirm acceptance/rejection.
  - 2026 plan: expand to 5 countries in Feb 2026; then expand to other markets based on results.
  - Next steps: partner with Wolt team on UX/tech designs and fraud/abuse guardrails.
- UXR Study on Dx Returns: results to be shared at next Returns IR.

Mini-PRD: Dx Returns M1
- Goal: validate the feature just works and Cx like/trust it.
- M1 Experience:
  - Cx chooses Store or Doorstep return option
  - Cx charged fee for Doorstep Returns (fee TBC by 1/30)
  - Dx assigned task to pick up item from Cx doorstep
  - Cx notified when Dx is on the way
  - Dx picks item (no validation) and heads to Mx
  - At Mx, Dx attempts return; if declined, Cx still refunded (Dx records why)
- M1 Scope:
  - Submarkets: Tri-state area (CT, NJ, NY) + Seattle; NYC and Seattle pending legal approval due to Dx pay regulations
  - Mx cohort: All Retail Mx in these submarkets; ~1.2k stores; ~600 orders/week returned assuming 2% return rate
  - Cx cohort: Exclude CnR abusers and new Cx; includes 85% of NV Cx
  - Dx cohort: Dx with 5+ Retail orders in L30D with high quality; top 9% of NV Dx

Tech Approach
- Leverage legacy alcohol returns tech by tweaking existing CreateReturnOrder() flow; simple additions/changes for M1 in Q1.
- Pedregal: M1-M5 tests not built on Pedregal to move fast in H1. Before expansion in Q3, build full-scale reverse logistics solution on Pedregal (Task Platform, native reverse logistics foundation), starting with D Returns (multi-destination support) to unlock Exchanges, Try before you buy, Errands.

Exit Criteria
- 95% of Cx report experience is trustworthy (Voice of Cx)
- 80% Return Completion Rate (vs ~14% for Cx Returns)

Things to watch
- Is handover doable or is contactless P0 for product-market fit?
- How bad will fraud/abuse get without guardrails?

Next Steps
- M1 Design Review on 1/30
- Dx Returns UXR Study by 1/30
- M1 Launch ETA: late March

## 4/ Appendix: 2026 Roadmap Tracker

Key Initiatives, Launch ETA, Big Swing, Est KR Impact, Status, Next Milestone

Cx Outcome 1 [Convenience]
- Fix P0 Cx App Returns Bugs + Paper Cuts: Squash ~20 paper cuts and bugs in the experience. Feb, In Development, Pushing fixes to production starting this week.
- Dx Doorstep Returns: Dx goes to the Cx’s doorstep to pick up the item and return it to the Mx. March (M1), Big Swing, Design Review, M1 Design Review by 1/31.
- Barcode Coverage: Increase % of orders with a return receipt photo, Early Q2, Big Swing, Not Started, Product Brief in late Q1.
- High Craft Cx Returns Flow: Elevate UX to make returns frictionless and transparent, TBC, Exploration, Design Review in mid Q1.

Cx Outcome 2 [Satisfaction]
- Expanding auto-approval: Automatically match red card refunds to ordered items and issue refunds to Cx regardless of in-app progress. April 30th, Big Swing, Exploration, Product Brief by Feb 28th.
- Payment processing: If Cx fails to choose refund method within 24H, issue funds back to original payment method. May 31st, Not Started, Product Brief by March 31st.
- Refine C&R policy: Re-evaluate return gate policy and refine C&R payouts to balance fairness with Cx satisfaction. March 31st, Exploration, Product Brief by Feb 15th.

Cx Outcome 3 [Adoption]
- ShopEx: Include returns eligibility and information higher in the funnel (store page, VLP, PDP). H2, Not Started, Work calendarized to begin in 2026.

## Images

- image23.png
- image11.png
- image14.png
- image6.png
- image19.png
- image2.png
- image8.png
- image15.jpg
- image13.jpg
- image10.png
- image22.png
- image9.png
- image25.png
- image3.png
- image5.png
- image20.png
- image1.png
- image21.png
- image16.png
- image18.png
- image7.png
- image12.png
- image26.png
- image24.png
- image17.png
