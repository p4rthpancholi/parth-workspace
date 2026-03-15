## Dx Returns Engineering Tradeoff 

Ref: [NV Cx / Dx Returns Tech Strategy](https://docs.google.com/document/d/1-sDxYCKbY6P4tK6I5KS3Pd57wKkHNXdkgh6IcM_6atc/edit?tab=t.0#heading=h.kadmn4wyo420)

**Tldr; How much of Dx Returns M1-M5 will be throwaway work?**  
We estimate: 

* \~80% of BE \+ \~50% of FE; \~26 weeks BE \+ \~22 weeks FE  
* **Platform Changes:** \~10 weeks  
* **Dx App Changes:** \~6 weeks iOS \+ \~6 weeks Android \+ \~6 weeks BE  
* **Dx Pay & Assignment Changes:** \~4 weeks BE  
* **Cx App Changes:** \~4 weeks iOS \+ \~6 weeks Android \+ \~6 weeks BE 

This is primarily due to building Dx Returns on legacy Order \+ Delivery constructs, while the long-term solution will be Pedregal-native Reverse Logistics Platform (RLP) with first-class Return entities. 

We are intentionally repurposing existing constructs (e.g., modeling Returns and Orders) to accelerate launch and de-risk the product hypothesis before committing to a scaled platform build.

**What exactly is driving the throwaway?**

1. **Foundational Modeling: “Return as an Order” (Largest Driver)**   
   1. Problem  
      1. Reverse logistics does not exist as a first-class construct in legacy  
      2. Dx Returns is currently piggybacking on existing Dx initiated return flows (e.g. Alcohol)  
   2. Legacy Approach  
      1. Reuser Order Platform  
      2. Create “Return Order”  
      3. Add Tracking \+ refund triggers  
   3. Level of Effort  
      1. \~10 weeks (reuse infra \+ tracking \+ refund orchestration)  
   4. Why throwaway?  
      1. RLP will introduce first-class Return entities and separate state machine  
      2. Order-based modeling will be deprecated  
   5. Trade off  
      1. Sunk cost of \~10 weeks to enable end of April \`Cupcake Build\` delivery  
      2. Invest \~42+ weeks to build Reverse Logistics platform (end to end flows), pushing delivery to end of July  
   6. Notes:  
      1. Share requirements to order platform team through intake for Pedregal vision  
      2. 

2. **Dx Pay Setup & Assignment Changes in Deep Red:**  
   1. Approach  
      1. Integrate Dx Pay and Assignment logic in existing legacy delivery architecture  
   2. Level of Effort  
      1. \~ 2 weeks (Dx App) \+ \~2 weeks (Dx Assignment)  
   3. Why throwaway?  
      1. Pay model and assignment logic will need to be re-integrated within Pedregal-native abstractions.  
   4. Trade off:  
      1. Sunk cost of setup (\~4 weeks) in legacy to enable end of April \`Cupcake Build\` delivery   
      2. Effort to put build on pedregal will not meet the M1 timelines since this work is tightly coupled with the foundational work. 

3.  **Dx App Changes**  
   1. Legacy Approach  
      1. We will reuse Delivery model and Foundry to accelerate timelines  
   2. Level of Effort  
      1. BE: \~6 weeks; FE: \~6 weeks x 2 (ios / Android)   
   3. Why throwaway?   
      1. To optimize bandwidth, the ideal approach is to immediately adopt Mosaic, PG and on-a-dash in Pedregal. Existing Delivery model/Foundry will be deprecated  
   4. Trade off  
      1. Sunk cost of \~18 weeks to enable end of April \`Cupcake Build\` delivery  
      2. Invest \~32 weeks  (BE: \~12 weeks, FE: \~10 weeks x 2\) to build using Mosaic/PG/on-a-dash in Pedregal, pushing delivery to mid June (1.5 months delay)  
   5. Risk:  
      1. As of today’s RFC review with Dx App Platform, we learned the Figma designs are not aligned with the Nexus vision and will need to be revised for better alignment.  
      2. This would introduce additional work to enable a Pedregal native build \- team will follow up with Designers for aligned approach.  
4. **Cx App Changes**   
   1. Legacy Approach  
      1. We are leveraging Self-Help, CnR, Order Platform and DIP to host the returns experience for the Dx Returns lifecycle.  
   2. Level of Effort   
      1. Total effort BE: \~18 wks; FE: 16 wks of which throwaway is: BE: \~6 wks; FE: \~6 wks  
   3. Why throwaway?  
      1. These capabilities don’t currently exist in Pedregal and will require a migration post availability.  
   4. Trade off  
      1. Migration cost of \~12 weeks (across both BE/FE) to accelerate delivery to Q2 versus start implementation in Q3 once partner services are available in Pedregal. 

**What would a “throwaway-minimized” plan look like?** 

To materially reduce throwaway:

1. Adopt Mosaic / PG / On-a-dash immediately for Dx App.  
2. Introduce Return as first-class entity now (instead of Order-backed modeling).  
3. Build a reverse fulfillment abstraction layer upfront.  
4. Delay Cupcake to align with Pedregal dependencies → Pushes delivery to Q4 2026\.

The tradeoff is primarily to **accelerate learnings and find product market fit** vs **build efficiently with architectural cleanliness.**

**Why are we comfortable with high throwaway?**

Dx Returns is a risky bet:

* Fraud rates unknown  
* Completion rates unproven  
* Unit economics unvalidated  
* Merchant variance high

Building full RLP before validating product viability risks over-investment in infrastructure for an unproven surface.

The current approach buys:

* Early adoption signal  
* Fraud exposure data  
* Unit economic clarity

before committing to 40-60+ weeks of Pedregal-native platform work.

**What have we tried to accelerate the pedregal build? Include biggest pedregal dependencies and when they can commit to onboarding this on their platform**

We will be able to integrate with all partners/dependencies on pedregal by the end of H1. The partners who might not be completely on pedregal support integration with legacy platform via shim layer. Task Framework and Order platform are already supporting onboarding on pedregal. Other dependencies like Pay-in, Pay-out, Dx Assignment, Fraud, CnR plan to migrate key features by end of H1 while also supporting legacy shim. 

| Dependencies | Pedregal Availability | Proven Stability | Notes |
| :---- | :---- | :---- | :---- |
| **Order Platform** |  | N/A | Currently supporting pedregal onboarding and shim to legacy |
| **Task Platform** | End of H1 |  |  |
| **Dx App Platform** | Ready to onboard | No  | First use cases will be onboarded in March |
| **Nexus Task offer** | End of H1 | N/A |  |
| **CnR** | End of H1 | N/A | With Shimming to legacy. Shim support will be till H2 |
| **Pay-In / Pay-Out** | End of H1 | N/A |  |
| **Mx Payout** |  |  |  |
| **Dx Assignment** | End of H1 | N/A | targeting for e2e live traffic before end of H1 |
| **Dx Pay** |  |  |  |

