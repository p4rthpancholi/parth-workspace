# Product Brief: Dx Doorstep Returns
Source: https://docs.google.com/document/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg

Working Team: Andre Jacobovitz

Seamus Creedon
Ria Thakkar
Amit Yadav
Parth Pancholi
Salonee Gupta
Yunyu Zhou
Gustavo Barbosa
James Lo
Amrik Kochhar
Liz Osaki
Toluwani Omotinugbon
Kowsik Krishnan
Nate Lemieux

Date: Dec 12, 2025

## A. Executive Summary

### Prompt, Description

**What's the problem?**  
"Cx tell us they sometimes hesitate to purchase retail items on DD, as they worry that if the item doesn't meet their expectations upon delivery, their only recourse is to schlep to the store to return the item. This "burden" 1/ explains why only ~10% of Cx who start a return on DD end up completing the return, 2/ diminishes DD's core value prop of convenience, and 3/ suppresses conversion for high-return retail categories like apparel, electronics, and beauty."

**What are the root causes of this problem?**  
"Cx tell us (source) that they find the current DD return process burdensome because: 1. [P0] Cx don't have time to go to the store to return the item. Cx tell us that the time and effort required to go back to the store is the primary reason they abandon returns: "I don't have time to return items in store. This is why I have most, if not all, of my items delivered" 2. [P1] Even if Cx go to the store, they are not confident they'll be able to return in. Cx tell us they are anxious that their return will be declined by the Mx, informed by bad past experiences; "last time I went to the store, they had to get another employee... the barcode did not work""

**What's the opportunity?**  
"DD cannot win Retail without a truly convenient return experience. With return rates of ~40% in apparel and ~20% in other retail categories, Cx expect--and are willing to pay for--a hassle-free returns product. Solving this pain point will not only remove a major barrier to retail conversion, but also unlocks a scalable reverse logistics engine that can power future retail offerings like exchanges, try-before-you-buy, and even everyday errands handled by DD."

**What is our proposed approach and what will we achieve?**  
"Our proposed first step towards a scalable reverse logistics engine is to launch a Dx Doorstep Returns cupcake in H1-2025. This cupcake will validate our three riskiest hypotheses: 1/ that we can build a workable product with a returns acceptance rate of 95%+, 2/ that Cx are willing to pay for a "returns fee" that puts this product on a path to VP neutrality, and 3/ that fraud can be contained to within acceptable thresholds. For our cupcake, we propose launching at 3 Mx where we can quickly test our riskiest hypothesis: 1/ Dick's Sporting Goods (to pressure-check this works E2E especially for apparel, which has the extra challenge around used items), 2/ Best Buy (an "advanced course Mx" to pressure-check fraud vectors), and 3/ Lowe's (to test Cx willingness to pay for low-price items). If we prove-out these 3 riskiest hypotheses in H1-2025, we will then scale Dx Doorstep returns to all Retail Mx in H2-2026. As for the cupcake E2E experience, below is a TLDR (more details further in this doc) - Cx App: Cx will see clear messaging in the shopex that DD now offers Doorstep Returns; in the returns flow, Cx can choose either "go to the store" (free) or "Doorstep Returns" (paid). - Fees: We will charge Cx a $4.99 return fee, informed by learnings from the Parcel's pickup product (they charged $5), and aligns with UXR findings on Cx willingness to pay ($5-$10). - Cx<>Dx Handover: At the Cx's doorstep, the Dx scans the barcode and photographs the item; if the barcode validation fails, the Dx cannot proceed with the return. - Dx<>Mx Handover (Happy Path): At the store, the Dx shows the receipt to the Mx, the Mx accepts it, the Dx photographs the "return receipt", and Cx is refunded within X hours. - Dx<>Mx Handover (Unhappy Path): If the Mx declines the return, the Dx documents the reason, and the item is re-delivered back to the Cx for a $4.99 "redelivery fee"."

**What are the biggest risks?**  
"1. [Dependency] There are critical P0 bugs in the Cx Returns flow that need to be fixed 2. [Economics] Dx Returns can't scale beyond cupcake, because it's cost-prohibitive. 3. [Fraud] Cx attempts a fraudulent return, e.g. places a bag of rocks inside the iPad box. 4. [Fraud] Dx falsely claims the Mx accepted the return, and keeps the item for themselves. 5. [Sentiment] Cx claims the Mx unfairly declined their return (or blames the Dx). 6. [Sentiment] Dx<>Cx confrontations over declined returns (e.g. barcode validation error) 7. [Broken Flow] Cx is blocked from returning because their order lacks a photo receipt."

**What will be true if we solve this?**  
"1. Primary: Return Completion Rate of 95% 2. Secondary: iGOV, DWR 3. Constraint: Xc FCO degradation for 3 Mx's"

## B. Problem Statement

[Coming on 12/8]

## C. Root Causes

[Coming on 12/8]

## D. Opportunity

Cx shopping retail items online expect a hassle-free returns experience; after all they can't physically inspect the item while shopping online, and only realize the item they purchased is not what they expected upon delivery. This explains how the "e-commerce returns TAM" in the US is a whopping ~$800Bn in GOV (source), with return rates reaching upwards of ~40% in apparel and ~20% in other retail categories.

In the spirit of being competitor aware, most online retailers' return experience provide Cx with the option to either 1/ schlep to the retailer's physical store, 2/ mail it back to the retailer via UPS/USPS/Fedex, or 3/ have a UPS/USPS/Fedex person come to their doorstep and pick the item up for them. We note that Amazon has set the bar for a best-in-class returns experience: no box or labels are required, just a QR code provided by Amazon.

Yet, we think the online retail returns space still suffers from three fundamental Cx pain points:

1/ Most of the time, the Cx still need to schlep somewhere to return the item, whether to a nearby store or a UPS/USPS/Fedex store to mail the item back to the retailer - which if you ask any online shopper, it's something they deeply dislike, since the whole point of online shopping is to not have to go to a store.

2/ It takes time for the return item to get processed and refunded. To save money, most online retailers use the slowest mail delivery method to ship the return item back to the retailer. As a result, most return flows can take upwards of a week to fully process and get refunded back to the Cx.

3/ While some retailers offer a "pickup" option, the experience is clunky and expensive. The way this usually works is the Cx can schedule a UPS/USPS/Fedex person to pickup the item from their doorstep. We gave this a try for Nike and Amazon, and note that 1/ it's super expensive (with Nike charging $21 Amazon charging $7.99), 2/ it's actually easy to miss the delivery person at the doorstep (see Appendix for more info).

We think there is a massive opportunity for DD to build a best-in-class "Dx Doorstep Returns" experience; we have conviction this could be a unique differentiator and a moat for DD's retail business. Namely, a best-in-class Dx Doorstep Returns experience entails: 1/ ultra-fast pickup, with Dx available to pickup the item in <1 hour, 2/ affordable, with Cx paying a returns fee they feel is reasonable and fair, and 3/ reliable, ie no missed pickups and clear transparency throughout the experience. Imagine this Superbowl commercial: "Order hundreds of thousands of retail items from your neighborhood on DD, and get it delivered < 1 hour. If you are not satisfied, we'll pick it up from you in <1 hour, and return the item for you -- you'll get refunded that same day."

We also think that building a "Dx Doorstep Returns" experience is a first step towards unlocking an even larger reverse logistics product. Once we build the tech for Dx to pickup items from the Cx's doorstep, we can then explore other reverse logistics products such as:

- Exchanges: Cx can request a Dx to return an item to the store, exchange the item for something else (e.g. my Jordans size 11 did not fit me, please get size 10.5 instead), and deliver it right back to the Cx.
- Try before you buy: I can purchase 2 different Jordan shoe sizes (11 and 11.5). Upon delivery, the Dx wait for me to try both shoes, and returns the one I did not want to keep to the store.
- Errands services: I can request a Dx to run errands for me: drop items at dry cleaning, return an Amazon box at my local UPS store, return a 1P purchase to their physical store, or drop-off an item at a friend's house.
- Dashpass benefits: We can weave in reverse logistics as a key Dashpass benefit for Cx; e.g. Dashpass subscribers have "1 free Dx Returns" per month.

That said, in the spirit of "making the main thing, the main thing", we will laser-focus our H1-2026 efforts (and this product brief!) on building and launching Dx Doorstep Returns. Later in 2026, we'll come back with follow-on product briefs on the other reverse logistics products outlined above.

## E. Approach

We will solve Cx's hesitancy in shopping retail items on DD by building and launching a Dx Doorstep Returns product in H1-2025. Given this is our first serious foray into a reverse logistics product at DD, we recognize this will entail building a "new muscle" for DD -- as such, our learning goals for our cupcake are to pressure-check the three riskiest hypothesis with building a Dx Doorstep Returns product:

1/ Can we build a workable end-to-end product, with a returns completion rate of 99%?  
2/ Are Cx willing to pay a reasonable "returns fee" that puts the product on a path to VP neutrality  
3/ Can we build a product that is not doomed by fraud and abuse

If we prove-out these 3 riskiest hypotheses, we will then scale Dx Doorstep returns to all eligible Retail Mx in H2-2026 -- and also start building towards other reverse logistics products like exchanges, try before you buy, etc

As a starting point, we propose launching the cupcake in a subscale fashion; namely, limited to 3 Mx's, so that 1/ it limits the blast radius as we iterate on the product, 2/ gives us an opportunity to quickly test our riskiest hypotheses, and 3/ provides us with a proverbial sandbox to iterate on product specs like fees, fraud guardrails, etc.

### Mx Table

| Mx | Why we picked it | Orders / Week | Returns / Week | Completed Returns | Receipt Coverage |
| --- | --- | --- | --- | --- | --- |
| (DSG) | X% of DSG's GOV is apparel. We can pressure-check risky hypothesis #1 - especially since we worry Cx can abuse returns of apparel items (used, damaged). | 8K | ~200 | 10% | ~85% |
| (Lowe's) | X% of Lowe's GOV is <$X item price. We can pressure-check risky hypothesis #2 -- ie are Cx willing to return low-priced items? | 13K | ~500 | 13% | ~90% |
| (BBY) | BBY is the Retail Mx with the most fraud on DD. We can pressure risky hypothesis #3 - can we build a product that is not doomed by fraud? | 13K | ~300 | 17% | ~90% |

### Cupcake E2E Experience

| Epic Story | User Story | Cx App (Prototype) | Dx App (Prototype) | Key Nuance |
| --- | --- | --- | --- | --- |
| Cx shops retail items on DD's online storefront | As a Cx shopping retail storefronts on DD, I see shopex messaging that DD now offers Dx Doorstep Returns as an option. |  | N/A | We'll consider making use of badging, banners, and other go-to-market tools. |
| Cx goes through the returns flow | As a Cx who started a returns flow on DD, I now have the option to pick either "Go to the store" or "Dasher Doorstep Returns". |  | N/A | We need to find a way to reduce Cx anxiety on what this entails, and also set expectations on fees we'll charge. |
| Cx validates that the item meets Mx return policy | As a Cx, I acknowledge and photograph my item to prove that it is not used or damaged, to maximize the chances the return is accepted. |  | N/A | We want to use this opportunity to alert the Cx that if their return is not accepted by the Mx, they are on the hook for the item to be delivered back to them. |
| Cx are charged a fee for the service | As a Cx, I am charged a $4.99 fee for Dx Doorstep Returns -- regardless if it's ASAP or scheduled. |  | N/A | $4.99 is informed by learnings from the Parcel's pickup product (they charged $5), and aligns with UXR findings on Cx willingness to pay ($5-$10). |
| Dx is assigned a task for Doorstep Returns | As a Dx, I can now accept a "Returns Pickup" task at the Cx's doorstep for a fair pay, and without fear of Cx confrontation. |  |  | [Placeholder for Dx Pay] |
| Cx are alerted when the Dx is close-by | As a Cx, I am alerted by the DD app that the Dx is on their way, so that I don't miss the Dx when they arrive at my doorstep. |  |  | We need to make sure the Cx does not miss the Dx at their doorstep. We'll consider other levers like long vibrations in the Cx's phone. |
| Cx hands-over return item to the Dx | As a Dx, I scan the barcode of the item to make sure it's correct, and photograph it. If barcode validation fails, I can't proceed. |  |  | The Dx will be guided to take a photo of the inside of the box. If the barcode validation fails, the Dx tasks ends at that point. We never have the Dx confront the Cx about it. |
| Dx arrives at the store, returns the item | As a Dx, I present the item to the Mx along with a receipt barcode image found in the Dx App, so Mx has all the info it needs. |  |  | We will leverage the same flow implemented by the Dx Swipe and Unassign returns product. |
| Happy path, item is refunded to the store | As a Cx whose return was accepted by the Mx, I get a copy of the returns receipt and get refunded by DD that same day. |  |  |  |
| Unhappy path, item is redelivered to Cx | As a Cx whose return was not accepted by the Mx, DD explains to me why, and the item is redelivered to me by the Dx (for a $4.99 fee). |  |  | As a guiding principle, we want to make sure the Dx is never left holding the return item. No matter the reason for the Mx decline, the Dx is always asked to return the item to the Cx. |

## F. Risks

### Risks, Type, Mitigation

- There are critical P0 bugs in the Cx Returns flow that need to be fixed (Dependency)
- "Dx Returns can't scale beyond the cupcake, because it's cost-prohibitive." (Economics)  
  "To mitigate this risk, as a starting point we will 1/ charge Cx a $4.99 fee for Dx Doorstep returns, and in the long-term 2/ find ways to shave-off costs from the ecosystem (e.g. batching returns with a Rx delivery)."
- "Cx attempts a fraudulent return, e.g. places a bag of rocks inside the iPad box." (Fraud)  
  "To mitigate this risk, we will require Dx to take a photo of the inside of the box upon pickup as we posit this will have a "big brother effect" on fraudsters + give us a paper trail. At the same time, it'll be the Mx (not the Dx) who will adjudicate whether the item was fraudulent."
- "Dx falsely claims the Mx accepted the return, and keeps the item." (Fraud)  
  "To mitigate this risk, Dx can only mark an item as 'return accepted' if they 1/ first take a photo of the return receipt (with associated OCR detection), and 2/ are within the Mx geofence."
- Cx claims the Mx unfairly declined their return (or blames the Dx). (Sentiment)  
  "To mitigate this risk, we'll set Cx expectations during the returns flow that 1/ the item is unused and not damaged, and 2/ that if their return is declined by the Mx, the Cx is on the hook for paying for redelivery."
- Dx<>Cx confrontations over declined returns (e.g. barcode validation error). (Sentiment)  
  "To mitigate this risk, we'll make it clear it's not the Dx's job to adjudicate whether the return is fraudulent - that is on the Mx. The Dx's job is to pickup the item from the Cx's doorstep and take it to the Mx."
- Cx is blocked from returning because their order lacks a photo receipt. (Experience)  
  "To mitigate this risk, we'll 1/ limit the cupcake to Mx with 90%+ receipt coverage, and 2/ offer Cx the ability to use a physical photo receipt if that's available to them."

## Images

- image5.png
- image2.png
- image17.png
- image4.png
- image7.png
- image15.jpg
- image16.jpg
- image8.png
- image12.jpg
- image9.jpg
- image13.jpg
- image14.jpg
- image18.jpg
- image3.png
- image6.png
- image1.jpg
- image10.jpg
- image11.jpg
