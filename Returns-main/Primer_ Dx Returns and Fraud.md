# **Primer: Dx Returns and Fraud**

DRI: [Andre Jacobovitz](mailto:andre.jacobovitz@doordash.com)  
Date: Mar 9, 2026  
---

1. **Context**  
   1. Dx Returns is a new DD product that lets Cx request a Dx to pick up a return from their doorstep and drop it off at the Mx on their behalf—no trip to the store required. Here is where the product stands:  
   2. Our strategy is to launch Dx Returns at subscale in select markets, and through a series of lightweight tests, “crack the formula” for a truly product that we can begin to scale to all submarkets.  
   3. Here is the list of lightweight tests we’ll run at subscale:  
      1. \[M1\] Cx trust the chain of custody: Dx picks the item from their doorstep, returns it to the Mx  
      2. **\[M2\] DD can build guardrails that mitigate fraud but are not too burdensome for Cx/Dx**  
      3. \[M3\] If Mx declines the return, the fair outcome is for Dx to re-deliver the item to the Cx  
      4. \[M4\] We can mobilize Dx to accept Doorstep Returns tasks, and meet committed ETAs   
      5. \[M5\] Cx are willing to pay a fee that makes the product an efficient CPIGOV investment   
   4. This document delves into our M2 test \- mitigating fraud for Dx Returns \- launching in mid-Q2.  
2. **Problem Statement**  
   1. Dx Returns is highly susceptible to fraud from both Cx and Dx—and without the right guardrails in place, unchecked fraud costs could sink the product before it ever has a chance to scale.  
3. **Risky Hypothesis**  
   1. We can implement effective guardrails that mitigate Cx and Dx fraud vectors, but are not too burdensome that make the product unusable or too high-friction.  
4. **Expected Cx and Dx Fraud Vectors for Dx Returns**  
   1. Cx Fraud  
      1. Cx tries to return a used or damaged item – and then blames the Dx or Mx.  
      2. Cx tries to return a different item than they originally bought – and then blames the Dx or Mx.  
      3. Cx returns an incomplete item, missing key components  – and then blames the Dx or Mx.  
      4. Cx attempts to return a non-returnable item  – and then blames the Dx or Mx.  
   2. Dx Fraud  
      1. Dx falsely claims Mx accepted the return – and keeps the item for themselves.  
      2. Dx falsely claims the Mx declined the item – and keeps the item to themselves.  
      3. Dx processes the item refund to their personal card   
      4. Dx damages or loses the item in transit and blames the Cx (or the Mx).  
   3. Cx\<\>Dx Collusion  
      1. Cx and Dx coordinate to fake a declined return — Dx "re-delivers" the item back to Cx, Cx keeps the item, and DD issues a full refund.  
5. **Tenets**  
   1. Minimize Friction for Good Actors: We only add fraud-prevention steps when the ROI justifies it. Every check should be nearly invisible to honest actors and triggered only when risk signals warrant it.  
   2. App Governs, Dx Execute: The Dx App—not the Dx—determines return eligibility. Dx are logistics operators, not loss-prevention officers; the app makes the calls so the Dx doesn't have to.  
   3. De-escalate, Then Let the Mx Decide: Dx never confront Cx about item condition. If concerns arise, Dx completes the return and lets the Mx make the final call.  
   4. Every Handoff Leaves a Trail: Photos are captured at each critical moment—Cx doorstep and Mx counter—so disputes can be resolved in minutes with clear evidence, not he-said/she-said.  
   5. Financial Signals Close the Loop: A return isn't complete until a Red Card swipe confirms the refund reached the right destination. No signal means no Dx pay until reconciled.  
6. **Proposed Approach**

| What we’ll build | Vectors it mitigates… | Unhappy paths… | … and how we’ll mitigate it |
| :---- | :---- | :---- | :---- |
| **Moment: Cx requests a Dx return** |  |  |  |
| **Checkbox screen for Cx to ack condition of the item** | \[Cx Fraud\] Cx returns used/damaged item | Cx lies about item condition (says it’s new) — but then blames Dx or Mx | \[P1\] We started building a prototype for ‘Return Check’, an AI-powered feature that uses photos of the item being returned, to determine if the item meets the Mx’s return policy. We’ll share more at a future IR. |
| **Moment: Dx meets Cx at doorstep** |  |  |  |
| **Dx must take a photo of the item (inside and outside)**   | \[Cx Fraud\] Cx returns a different item \[Cx Fraud\] Cx returns used/damaged item | Cx refuses to let Dx open the package to take a photo | \[P0\] If Cx declines photo of the inside package, Dx does not take that photo (tenet: no confrontation with Cx); but we flag the order for further review.  |
| **Dx must scan the item barcode to validate that it’s correct** | \[Cx Fraud\] Cx returns a different item | Barcode scanning fails due to DD Catalog issue  | \[P1\]  If barcode scanning fails, allow Dx to wrong scan override *as long as* we detect a wrong scan override in the original order. If we did not detect a wrong scan override in the original order, we cancel the Dx Return. |
|  |  |  |  |
| **Moment: Dx returns item to Mx** |  |  |  |
| **If Mx accepts, Dx must take a photo of the return receipt.** | \[Dx Fraud\] Dx falsely claims Mx accepted return  | Dx uses the original receipt or a fake return receipt  | \[P0\] Microblink OCR tech will confirm if it’s a return receipt. If OCR detects it’s not a return receipt, then we have a Fraud Queue Associate review the receipt. If the receipt was not a return receipt, the Dx gets a Contract Violation. |
| **If Mx declines, Dx must take item back to Cx (more on this, later in this doc)** | \[Dx Fraud\] Dx falsely claims Mx declined return | Dx doesn’t bother going to the store, “declines” from their car to get redelivery fee | \[P0\] Dx can only decline a return while inside the Mx geofence. We will also closely monitor Dx with large number of “declines” |
| **Moment: Mx refunds the Dx** |  |  |  |
| **Dx only gets paid if 1/ we detect a refund swipe to the Red Card.** | \[Dx Fraud\] Dx gets refund to personal card | DD does not get red card refund signal (ie technical issue)	 | \[P0\] If no Red Card refund is detected, Fraud Associate reviews return receipt photo, and confirms 4 digits match the Red Card. |
|  |  | Mx only provides store credit option | \[P0\] Escape hatch for Dx to take a photo of the receipt \+ store gift card and send it to DD |

7. **Success Criteria (how will we know M2 works):**  
   1. Fraud Costs \<8% of GOV (same as % of NV Retail)  
   2. Returns completion rate falls by X% (will define acceptable rate post-M1)  
   3. Average task time \<Y minutes (will define acceptable task time post-M1)  
   4. Voice of Dx and Cx sentiment remains at least neutral  
8. **Next Steps**  
   1. UX Design review in late Mar / early Apr

**5\. Appendix: Hypothetical Scenarios**

Anecdote 1: Cx Fraud \- "The Switcharoo"  
Sarah orders a $300 Dyson vacuum from Target, uses it for a week, then swaps out the expensive attachments with cheap eBay knockoffs before requesting a Dx Return. She checks the box saying "item is unused and in original condition." Dx Marcus arrives, scans the barcode (passes), and takes photos of the outside and inside of the package. The inside photo clearly shows generic attachments instead of Dyson-branded ones. Marcus takes the vacuum to Target anyway (no confrontation). Target inspects it, notices the switched parts, and rejects the return. Sarah is not refunded. When she contacts support claiming "the Dasher must have stolen my attachments," support pulls up Marcus's pickup photos showing the knockoff parts were already there. Appeal denied.

Anecdote 2: Dx Fraud \- "The Phantom Return"  
Cx Mike requests a return for his $400 iPad to Best Buy. Dx Jamie picks it up, properly scans the barcode and takes photos. But instead of going to Best Buy, Jamie decides to keep the iPad. He drives to a Starbucks, buys a coffee, photographs the coffee receipt, and attempts to mark the return complete. The app immediately blocks completion: OCR detects the receipt is a "Sale" receipt from "Starbucks," not a "Return" receipt from "Best Buy." Because no valid return receipt is submitted and no Red Card refund signal is detected, the return is never marked complete and Jamie receives no pay. A Fraud Queue Associate reviews the flagged submission, confirms the receipt mismatch, and issues Jamie a Contract Violation. Mike is protected and credited while DD investigates.

Anecdote 3: Cx Appeal Blocked \- "But I Swear It Was Perfect\!"  
Lisa returns $180 Nike running shoes to Dick's Sporting Goods via Dx Returns. Three days later, she contacts support: "The Dasher damaged them\! I sent back brand new shoes and Dick's says they were worn. I want my refund\!" Support pulls up the pickup photos taken at Lisa's doorstep — the outside package photo shows a re-taped box, and the inside photo clearly shows visible wear on the soles, dirt marks, and creasing on the shoes. Support responds: "The photos from pickup show the shoes were already in worn condition before the Dasher touched them. Dick's rejection aligns with the documented condition." Appeal denied in under 5 minutes. No investigation needed.  
