# **Dx Returns M2 Fraud Guardrails \+ Unhappy Paths**

Feb 23, 2026  
---

**1\. Tenets for Fraud Guardrails**

* **Minimize Friction for Good Actors**: Only introduce fraud-prevention friction when the ROI justifies it. The less burden we place on legitimate customers and Dashers, the more attractive the product becomes to good actors.
* **System-Driven Decisions**: The Dx app—not the Dasher—determines whether a return item meets the merchant's return policy. Dashers never make judgment calls about item legitimacy.
* **De-escalation Over Confrontation**: Dashers never confront customers about item condition. If concerns arise, Dashers complete the pickup and let the merchant make the final determination.
* **Risk-Based Friction**: Higher-risk customers and Dashers undergo additional validation steps. (Note: M2 skips risk-based checks since we're limiting Dx Returns to pre-validated low-risk users only.)

**2\. M2 fraud guardrails \+ unhappy paths**

* **P0**: Will be launched as part of M2  
* **P1**: Will be launched post-M2

| Guardrail | User Story | P(x) | Vectors it mitigates… | Unhappy paths…. | Mitigation for the unhappy path…. |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Before Cx requests a Dx return** |  |  |  |  |  |
| **Cx must ack item condition**  | As a Cx, I must ack the item’s condition meets Mx policy before starting a Dx Return | **P0** | \[Cx Fraud\] Cx returns used/damaged item | Bad-faith Cx lies about item condition  | **\[P1\]** for high-risk Cx, we use [Nithin Alexander](mailto:nithin.alexander@doordash.com)’s prototype to check the condition of the item. If prototype confirms item is used or damaged, we don’t allow Dx Returns  |
|  |  |  |  | Good-faith Cx admits the item is used or damaged | **\[P1\]** use [Nithin Alexander](mailto:nithin.alexander@doordash.com)’s prototype to 1/ estimate value of item, and 2/ provide the Cx with an option to either resell the item via peer-to-peer marketplace or to donate  |
| **When Cx hands return item to Dx** |  |  |  |  |  |
| **Dx must validate barcode** | As a Dx at the Cx’s doorstep, I must scan the barcode of the item to validate it’s correct | **P0** | \[Cx Fraud\] Cx returns a different item | Barcode scanning fails due to Catalog issue  | **\[P0\]** If barcode scanning fails, allow Dx to wrong scan override *as long as* we detect a wrong scan override from the original order. If we did not detect a wrong scan override in the original order, we cancel the Dx Return. |
|  |  |  |  |  |  |
| **Dx must take photo of item** | As a Dx at the Cx’s doorstep, I must take a photo of the outside and inside the package | **P0** | \[Cx Fraud\] Cx returns a different item \[Cx Fraud\] Cx returns an incomplete item \[Cx Fraud\] Cx returns used/damaged item | Cx refuses to let Dx open the package to take a photo | **\[P0\]** If Cx declines photo of inside package, Dx does not take photo of the inside (tenet: no confrontation with Cx) |
| **When Dx returns item to Mx** |  |  |  |  |  |
| **Dx must take photo of return receipt** | As a Dx, I must take a photo of the return receipt to confirm I completed the return | **P0** | \[Dx Fraud\] Dx falsely claims Mx accepted return  | Dx uses the original receipt or a fake receipt for the photo | **\[P0\]** OCR will detect if the receipt is not a return receipt; but the OCR detection will not be real-time. So by the time the confirmation comes, Dx will have completed the return — and so we then action on the Dx (e.g. contract violation) |
| **When Dx completes return at the Mx** |  |  |  |  |  |
| **DD must validate refund to Red Card** | As a Dx, I only get paid for the return task if a swipe is detected on the Red Card (either original Dx’s or Dx doing return)  | **P0** | \[Dx Fraud\] Dx gets refund to personal card | DD does not get refund signal to DD	 | **\[P0\]** As backup, use last 4 digits of card in receipt to confirm if refund was made to Dx’s Red Card or original Dx’s Red Card |


**3\. Appendix**

Refresher: Fraud Scenarios for Dx Returns

| Fraud Scenario | Likelihood |
| :---- | :---- |
| **Cx Fraud** |  |
| Cx tries to return a used or damaged item – and then blames the Dx or Mx.  | **High** |
| Cx tries to return a different item than they originally purchased, or places rocks inside the item package – and then blames the Dx or Mx. | **Medium** |
| Cx returns an incomplete item that is missing key components  – and then blames the Dx or Mx.  | **Medium** |
| Cx attempts to return a non-returnable item (e.g. correct item, but outside return window)  – and then blames the Dx or Mx. | **Low** |
| **Dx Fraud** |  |
| Dx falsely claims Mx accepted the return, but without actually returning it to the Mx – and keeps the item for themselves. | **High** |
| Dx falsely claims the Mx declined the item, but without even checking with the Mx – and keeps the item to themselves. | **High** |
| Dx processes the item refund to their personal card (instead of the original form of payment or their Red Card. | **Medium** |
| Dx damages or loses the item in transit and blames the Cx (or the Mx).  | **Low** |


**4. Example Scenarios: How Guardrails Work Together**

**Scenario 1: Cx Fraud - "The Switcharoo"**

Sarah orders a $300 Dyson vacuum from Target, uses it for a week, then swaps out the expensive attachments with cheap eBay knockoffs before requesting a Dx Return. She checks the box saying "item is unused and in original condition." Dx Marcus arrives, scans the barcode (passes), and takes photos of the outside and inside of the package. The inside photo clearly shows generic attachments instead of Dyson-branded ones. Marcus takes the vacuum to Target anyway (no confrontation). Target inspects it, notices the switched parts, and rejects the return. Sarah is not refunded. When she contacts support claiming "the Dasher must have stolen my attachments," support pulls up Marcus's pickup photos showing the knockoff parts were already there. Appeal denied.

**Scenario 2: Dx Fraud - "The Phantom Return"**

Cx Mike requests a return for his $400 iPad to Best Buy. Dx Jamie picks it up, properly scans the barcode and takes photos. But instead of going to Best Buy, Jamie decides to keep the iPad. He drives to Starbucks, buys a coffee, photographs the coffee receipt, and marks the return complete. Jamie gets paid initially. Within 24 hours, OCR flags the receipt as "Sale" instead of "Return" and detects merchant is "Starbucks" not "Best Buy." The system also confirms no refund hit Jamie's Red Card. Jamie's account is immediately deactivated for contract violation, the payment is clawed back, and he's required to return the iPad. Mike is protected and credited while DD investigates.

**Scenario 3: Cx Appeal Blocked - "But I Swear It Was Perfect!"**

Lisa returns $180 Nike running shoes to Dick's Sporting Goods via Dx Returns. Three days later, she contacts support: "The Dasher damaged them! I sent back brand new shoes and Dick's says they were worn. I want my refund!" Support pulls up the pickup photos taken at Lisa's doorstep — the outside package photo shows a re-taped box, and the inside photo clearly shows visible wear on the soles, dirt marks, and creasing on the shoes. Support responds: "The photos from pickup show the shoes were already in worn condition before the Dasher touched them. Dick's rejection aligns with the documented condition." Appeal denied in under 5 minutes. No investigation needed.

