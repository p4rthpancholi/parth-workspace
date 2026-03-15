# **Product POV: Dx Returns M3**

DRI: [Andre Jacobovitz](mailto:andre.jacobovitz@doordash.com)  
Date: Feb 2026  
---

**1\. Refresher**

* At a previous IR, we were asked to share our product POV for Dx Returns M3 (how to handle the scenario where the Mx declines the return), before Designers start crafting the M3 experience.  
* In Dx Returns M1 and M2, if the Mx declines the return item, the Dx is instructed to dispose of the item, while the Cx gets refunded for the item.


**2\. Problem Statement**

* This is a critical problem to solve before scaling Dx Returns.   
* With \~10% of returns expected to be declined by Mx for policy violations, the current M1/M2 approach is economically infeasible (DD absorbs 100% of declined item costs) and enables fraud abuse (no mechanism to flag or penalize bad-faith Cx or Dx).


**3\. Root Causes**

* Industry benchmark**:** \~15% of items returned by Cx violate Mx return policies \[[Source](https://a-us.storyblok.com/f/1021220/x/e7a99ec565/2023-consumer-returns-in-the-retail-industry.pdf?utm_source=chatgpt.com)\]  
  1. \~50% are due to "wardrobing" (Cx uses the item and then returns it)  
     2. \~50% are due to "fraud" (Cx returns an empty box, stolen item, or wrong item)  
* Our expectations for Dx Returns**:** \~10% of Dx returns will violate Mx return policies (vs 15% industry benchmark). We expect lower violation rates due to: 1\) Dx returns fee discouraging casual abuse, and 2\) M2 fraud guardrails


**4\. Strategy**

* Cx decides upfront, not in the moment**.** When requesting a Dx Return, Cx pre-selects what happens if Mx declines: pay to get the item back, or forfeit it. Dx only informed of Cx preference upon Mx decline.  
* Mx or Cx documents completion \- not Dx**.** Prevents Dx fraud by requiring independent proof: Mx provides receipt (if accepted) or Cx re-accepts item (if declined). Dx cannot unilaterally close a return.


**5\. Tenets**

* Dx follows a tight script. Dx App provides step-by-step guidance on how to interface with Mx and document their decision.  
* Mx is sole judge. Dx never challenges Mx. Mx determines whether to accept or decline the return. Dx plays no part in this decision and should never confront, appeal, or question Mx's decision.  
* Dx documents the outcome. Mx will not provide formal documentation. Dx must document Mx's decision and photographic evidence in the app.  
* Dx follows Cx's pre-selected preference. If Mx declines, Dx executes what Cx chose at submission: either remediate (get item back to Cx) or dispose. Dx has no discretion to deviate.  
* Cx is only refunded if Mx accepts. If Mx declines the return, Cx is not refunded. Cx always pays the initial returns fee regardless of outcome.  
* Dx is always made whole. Regardless of Mx's decision, Dx receives full pay and no ratings impact (unless Support determines Dx committed fraud).  
* Cx can always appeal. Cx receives an explanation for decline and can appeal to DD Support, who adjudicates using Dx-captured photos.


**6\. Exploration of approaches to get declined item back to Cx**

| Option | Description | Pros | Cons |
| :---- | :---- | :---- | :---- |
| **Option 1: Same Dx re-delivers** | Dx keeps declined item and immediately re-delivers to Cx. Cx charged re-delivery fee. | • No Mx dependency • Scalable to all Mx | • Dx may be uncomfortable with re-delivery • Cx pays re-delivery fee |
| **Option 2: Different Dx re-delivers** | Original Dx leaves item with Mx. New Dx retrieves from Mx and delivers to Cx. Cx charged re-delivery fee. | • Lower Cx confrontation risk (ie different Dx) • Cx scheduling flexibility (ie re-delivery is not ASAP) | • Mx must still store item • New Dx must locate item at Mx |
| **Option 3: Mx stores item, Cx picks up** | Dx leaves declined item with Mx at customer service desk. Cx picks up within 7 days (free). | • Dx avoids re-delivery (top anxiety) • No additional Cx fees | • Mx won't opt in to storing items (per S\&O team) • Cashiers won't follow storage protocols |
| **Option 4: Dx mails item to Cx** | Dx takes item to USPS/UPS/FedEx. Item shipped to Cx home address. Cx charged shipping fee. | • No Mx dependency • Max Cx convenience (home delivery) | • High shipping cost ($10-20/item) • Dx must detour to shipping location |
| **Option 5: Dx deposits item in 3P locker** | Dx deposits item in 3P locker network (e.g., Parcel Pending, Luxer One). Cx retrieves within 7 days (small fee). | • No Mx dependency • 24/7 Cx access, secure | • Requires locker coverage/partnership (no existing relationships) • Cx must travel to locker |
| **Option 6: Dx deposits at DashMart** | Dx deposits item at DashMart location. Cx retrieves within 7 days (free or small fee). | • Leverages existing DD infrastructure • Safer storage of item | • Limited to 100+ strategic markets (DashMart) • Cx must travel to DashMart |

**7\. Recommendation**

* M3 Launch: Option 1 (Same Dx re-delivers)  
  * **Approach:** Same Dx keeps declined item and redelivers to Cx (contactless) ASAP. Cx charged redelivery fee (same as regular Dx returns fee).  
  * **Why this works:**  
    - No Mx dependency (Mx storage infeasible per S\&O)  
    - Contactless delivery mitigates confrontation  
    - Cost-neutral economics with redelivery fee  
    - Scalable to all merchants  
* Fraud Prevention: Pre-Selection at Submission  
  * **How it works:** Cx chooses upfront what happens if Mx declines:  
    - **"Redeliver to me"** → Dx redelivers, Cx pays redelivery fee  
    - **"Dispose item"** → Dx disposes, Cx forfeits item (no refund)  
* **Why it prevents fraud:**  
  - Closed-loop system: Cx can't get both refund AND item  
    - No Dx incentive to falsely reject (must still redeliver if Cx pre-selected it)  
    - Eliminates loopholes before they become systemic abuse  
* Key Requirements  
  1. **Pricing:** Flat redelivery fee (same as regular Dx returns fee) regardless of item value. No waivers or exceptions—fee always charged if Cx pre-selected "redeliver"  
  2. **Contactless Delivery:** Launch with contactless delivery for all item values. If doorstep theft becomes pattern (\>5% of high-value redeliveries), add requirement for hand-to-hand delivery on items \>$300  
  3. **Handling Item Value Nuances:** Accept that most Cx will choose "dispose" for low-value items (\<$25) rather than pay redelivery fee. This is acceptable—losing low-value items creates accountability without significant economic impact  
* Future Iteration: Donation to Goodwill  
  1. Cx also provided the option to have the Dx donate the item to a local Goodwill.


8. **Unhappy Paths for Option 2 (Customer Redelivery)**  
* Cx refuses to accept redelivered item (confrontation risk): *How we handle:* If Cx confronts Dx during redelivery, Dx can back away, dispose of the item later, and inform Support.  
* Dx falsely claims Mx declined return (to get redelivery fee): *How we handle*: Dx must only decline in Mx geofence. Track Dx rejection rate; if individual Dx exceeds 5%, flag for investigation.  
* Cx disputes Mx decline decision: *How we handle*: Cx can appeal to Support. Support adjudicates using Dx photos. If Mx declined in error, Cx gets refund. Otherwise, appeal denied.  
    
9. **Success Criteria**  
* **M3 success:**  
  1. Low Dx fraud rate (\<5% false rejection claims)  
  2. Cost-neutral or positive economics with redelivery fee  
  3. Stable Cx satisfaction (NPS comparable to base returns flow)  
* **Kill/pivot signals:**  
  4. High Dx fraud rate (\>5% false rejections) after 3 months  
  5. Negative economics despite redelivery fee → reassess pricing model  
  6. High Cx complaint rate about confrontation (\>10%) → evaluate contactless delivery protocol


**10\. Next Steps**

- Design review in late Mar / early Apr

11. **Appendix: Example Scenarios**

Scenario 1: Happy Path \- Redelivery  
Jessica returns a $120 dress to Target after wearing it to a wedding. At submission, she selects "Redeliver to me." Target declines the return due to makeup stains. Dx Marcus documents the decline and keeps the dress. Jessica gets notified: "Return declined. Item will be redelivered within 2 hours. Redelivery fee applies." Marcus completes contactless redelivery to Jessica's doorstep. Jessica retrieves the dress—relieved to have it back rather than losing both the dress and her money.

Scenario 2: Happy Path \- Dispose  
Sarah returns a $45 shirt to Target. At submission, she selects "Dispose" (confident it will be accepted). Target declines for visible wear. Dx disposes per Sarah's pre-selection. Sarah contacts Support claiming she didn't understand the choice. Support shows her the submission flow with warnings: "If declined, you will lose both the item and your money." Sarah confirmed "Yes" at submission. Appeal denied. **Takeaway:** Pre-selection creates accountability—Cx knew upfront they could lose both item and money.

Scenario 3: Unhappy Path \- Cx/Dx Confrontation  
Mike returns a $200 jacket to Nordstrom. At submission, he selects "Redeliver to me." Nordstrom declines for odor/wear. Dx Aisha attempts contactless redelivery, but Mike opens the door and refuses the item, demanding she take it back to Nordstrom. Aisha backs away per protocol, disposes of the jacket later, and informs Support. Support reviews the case and upholds the decline. Mike escalates, but appeal denied—Mx was sole judge of return acceptance.

**DOCUMENT GRAVEYARD**

1. **Refresher**  
   1. At a previous IR, we were asked to share our product POV for Dx Returns M3 (how to handle the scenario where the Mx declines the return), before Designers start crafting the M3 experience.  
   2. In Dx Returns M1 and M2, if the Mx declines the return item, the Dx is instructed to dispose of the item, while the Cx gets refunded for the item.

   

2. **Problem Statement**  
   1. Mx decline is a P0 problem to solve before scaling Dx Returns. With \~10% of returns expected to be declined by Mx, the current M1/M2 approach is economically infeasible (DD absorbs 100% of declined item costs) and enables fraud abuse (no mechanism to flag or penalize bad-faith Cx).

3. **Root Causes**  
   1. Industry benchmark: \~15% of items returned by Cx violate Mx return policies \[[Source](https://a-us.storyblok.com/f/1021220/x/e7a99ec565/2023-consumer-returns-in-the-retail-industry.pdf?utm_source=chatgpt.com)\]   
      1. \~50% are due to “wardrobing”, ie Cx uses the item and then returns it  
      2. \~50% are due to “fraud”, ie Cx returns an empty box, a stolen item, a wrong item

   

4. **Strategy**  
   1. Wardrobing: Enable the Cx to get the item back, in case they want to keep it, donate it, or resell it.  
   2. Fraud: Dx captures photographic evidence, disposes of the item, and DD flags the Cx account for fraud. Evidence enables us to combat repeat offenders.

   

5. **Tenets**  
   1. Mx is sole judge. Mx determines whether to decline the return. Dx plays no part in this decision.  
   2. Dx follows a tight script. Dx App provides step-by-step guidance on how to interface with Mx and document their decision.  
   3. Dx never challenges Mx. Dx should never confront, appeal, or question Mx's decision. Dx's job is to take the return item to the Mx.  
   4. Dx documents the outcome. Mx will not provide formal documentation. Dx must document Mx's decline reason and photographic evidence in the app.  
   5. Dx is always made whole. Regardless of Mx's decision, Dx receives full pay and no ratings impact (unless Support determines Dx committed fraud).  
   6. Cx is only refunded if Mx accepts. If Mx declines the return, Cx is not refunded. Cx always pays the initial returns fee regardless of outcome.  
   7. Cx can always appeal. Cx receives an explanation for decline and can appeal to DD Support, who adjudicates using Dx-captured photos.

   

6. **Approach for ‘wardrobed’ Mx declines**

| Options | Description | Pros | Cons |
| :---- | :---- | :---- | :---- |
| **1/ Mx stores item, Cx picks up** | Dx leaves declined item with Mx at customer service desk. Cx picks up within 7 days (free). | No Cx re-delivery fee Simpler eng build Dx avoids re-delivery (top anxiety per UXR) | Some Mx won't all opt in to storage Cx inconvenienced (return to store) |
| **2/ Same Dx re-delivers** | Dx keeps declined item and immediately re-delivers to Cx. Cx charged re-delivery fee. | No Mx dependency Scalable to all Mx | High Cx confrontation risk (same Dx) Dx don't want to re-deliver (UXR) Cx pays re-delivery fee More expensive eng build |
| **3/ Different Dx re-delivers** | Original Dx leaves item with Mx. New Dx retrieves from Mx and delivers to Cx. Cx charged re-delivery fee. | Lower Cx confrontation risk (New Dx can’t be blamed) Cx scheduling flexibility | Mx must still store item New Dx must locate item at Mx Cx pays re-delivery fee More expensive eng build |
| **4/ Dx mails item to Cx** | Dx takes item to USPS/UPS/FedEx. Item shipped to Cx home address. Cx charged re-delivery (shipping) fee. | No Mx dependency Max Cx convenience (home delivery) | High shipping cost ($10-20/item) 3-7 day delay for Cx Dx must detour to shipping location |
| **5/ Dx deposits item in locker** | Dx deposits item in 3P locker network (e.g., Parcel Pending, Luxer One). Cx retrieves within 7 days (small fee). | No Mx dependency 24/7 Cx access, secure | Requires locker coverage/partnership Cx must travel to locker Size constraints for large items |

   

7. **Recommendation**  
   1. Option 1 (Mx stores, Cx picks up)  
      1. Rationale**:** Simplest build, fastest to market, no additional fees, and aligns with Legal POV.   
         1. We posit large-format retailers likely to opt in (they have the space to store): Home Depot, Lowe's, Best Buy, Target, Dick's Sporting Goods, Staples  
      2. Dependency**:** Validate with BD which Mx can store declined items for 7 days.   
         1. Only activate Dx Returns for Mx who opt-in to storage. This limits initial Dx Returns coverage, but ensures operational viability.  
   2. Contingency Plan: If Mx willingness is low, pivot to Option 2  
      1. Rationale**:** Cost-neutral economics (given re-delivery fee), unlike Option 4 (ongoing shipping costs) or Option 5 (partnership and infrastructure investment).  
      2. Mitigations**:** Higher Dx pay for re-delivery task (bonus for awkward situation) \+ contactless delivery (no face-to-face handoff reduces confrontation risk).

   

8. **Risks**   
   1. Cx doesn't pick up within 7 days:   
      1. Mitigation → Mx disposes of item after 7 days. Cx forfeits item. Cx can still appeal to DD Support if they claim notification failure.  
   2. Mx loses item:   
      1. Mitigation →  Cx escalates to Support. Support reviews Dx drop-off photos as proof of custody transfer. DD compensates Cx for item value \+ make-do credit.   
      2. Track Mx "lost item" rate; if \>5%, remove Mx from Dx Returns program.  
   3. Mx refuses to accept item for storage when Dx arrives:   
      1. Mitigation → Dx contacts Support via in-app chat. Support instructs Dx to execute Option 2 fallback (same-day re-delivery to Cx). Cx *not* charged re-delivery fee.   
      2. Track Mx "refusal rate"; if \>10%, remove Mx from storage program. Escalate to BD to reinforce training or exit partnership.

   

9. **Success Criteria**  
   1. Strong Mx participation by returns volume, high Cx pickup rate (\>70%), stable Cx satisfaction, low Mx lost-item rate (\<5%)

   

10. **Next Steps**  
    1. Connect with BD to validate which Mx can store declined items for 7 days. Priority Mx: Home Depot, Lowe's, Best Buy, Target, Dick's Sporting Goods, Staples.  
    2. Kickoff Design Explorations this month

11. **Appendix: Hypothetical Scenarios**  
    1. Scenario 1: Happy Path \- "The Event Dress"  
       Jessica orders a $120 cocktail dress from Target for a wedding. After the event, she tries to return it via Dx Returns. Dx Marcus picks it up, scans the barcode, and takes photos. When Marcus brings the dress to Target's customer service desk, the associate examines it and notices makeup stains on the collar and deodorant marks on the inside—clear signs the dress was worn. Target declines the return for violating their "unworn merchandise" policy. Marcus documents the decline reason in the app ("item shows signs of wear") and leaves the dress with Target per the storage agreement. Jessica receives a notification: "Your return was declined by Target due to item condition. You can pick up your item at Target customer service within 7 days, or appeal this decision." Jessica knows she wore the dress, so she picks it up the next day—she'd rather keep it than lose both the dress and her money. Target logs the pickup, and the case closes smoothly.  
    2. Scenario 2: Unhappy Path \- "The Abandoned Drill"  
       Mike returns a $75 cordless drill to Home Depot via Dx Returns. Dx Aisha brings it to the store, where the associate declines it because the battery is missing—violating the "complete item with all accessories" policy. Aisha documents the decline and leaves the drill at customer service. Mike receives notifications on Day 1, Day 3, and Day 6 reminding him to pick up his drill within 7 days. Mike ignores all notifications—he already bought a replacement drill and doesn't want to drive to the store. On Day 8, Home Depot disposes of the drill per the storage agreement. Mike contacts Support claiming he "never got the notifications." Support shows him the push/email/SMS history with delivery confirmations. Mike then claims he "didn't have time to pick it up." Support explains the 7-day policy he acknowledged when requesting the return, and that appeals for notification failure don't apply when all notifications were delivered. Appeal denied. Mike loses the drill and gets no refund—creating accountability for future returns.  
    3. Scenario 3: Unhappy Path \- "The Missing Tablet"  
       Chen returns a $200 tablet to Best Buy via Dx Returns. Dx Jamal brings it to Best Buy, where the Geek Squad associate declines it because the tablet has visible scratches on the screen and a missing charger—violating Best Buy's "like-new condition with all accessories" policy. Jamal documents the decline with photos showing the cosmetic damage and leaves the tablet at customer service per the storage agreement. Chen receives the decline notification and plans to pick it up the next day. But when Chen arrives at Best Buy, the customer service team can't locate the tablet. The manager searches the back room—nothing. Chen escalates to DD Support, claiming Best Buy lost his $200 tablet. Support reviews Jamal's timestamped drop-off photos showing the tablet in Best Buy's possession, proving custody transfer occurred. Support compensates Chen for the full $200 item value plus a $25 make-do credit for the inconvenience. Behind the scenes, DD tracks this as a "lost item" incident for this Best Buy location. If this store's lost-item rate exceeds 5%, DD will remove them from the Dx Returns storage program and escalate to BD to renegotiate liability terms or exit the partnership.

**Ria Adds:**

In the event that we automatically re-deliver the item 

|  | Stakeholder POV | Considerations |
| :---- | :---- | :---- |
| Cx Journey   | Happy path: I’m glad I got my item back |  |
|  | Unhappy path: I didn’t want to pay $9.99 for re-delivery  | Item may have been very inexpensive. Is there a case here for Dx discards item (i.e., item \<$10)? Even if it is “fraud”, it’s only available for cheap items (which Cx are less likely to return anyways)  |
|  | Unhappy path: I never said I wanted a re-delivery. Now I need to figure out what to do with this   | We’ve now added something to the Cx’s plate instead of taking it off |
|  | Unhappy path:  |  |
| Dx Journey  | Happy path: This is an easy re-delivery | Dx is happy with the return pay  |
|  | Unhappy path: I do not want to interact with this Cx | Do we tell the Cx the Dx is on their way with the item? Or do we just re-deliver it, then tell them?  |
|  | Unhappy path: I’m frustrated by this in-store experience, I want this to be over  | We should monitor retention for Dx that do returns \- make sure we’re not turning them off the platform as a whol.  |
|  | Unhappy path: I want to be done dashing now.  | In M3, we can’t do any Dx handoffs.  |

