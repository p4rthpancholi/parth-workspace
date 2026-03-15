# **PRD: Dx App Doorstep Returns M1**

Author: [Andre Jacobovitz](mailto:andre.jacobovitz@doordash.com)  
Team: [Ria Thakkar](mailto:ria.thakkar@doordash.com), [Parth Pancholi](mailto:parth.pancholi@doordash.com), [Amit Yadav](mailto:a.yadav@doordash.com), [James Lo](mailto:james.lo@doordash.com), [David Nguyen](mailto:david.nguyen2@doordash.com), [François Lambert](mailto:francois.lambert@doordash.com), [Shehab Mohsen](mailto:shehab.mohsen@doordash.com), [Salonee Gupta](mailto:salonee.gupta@doordash.com), [Yunyu Zhou](mailto:yunyu.zhou@doordash.com), [Ricardo Sanchez-Macias](mailto:r.sanchezmacias@doordash.com), [Deyuan Chen](mailto:deyuan.chen@doordash.com), [Patrick Martin](mailto:patrick.martin@doordash.com), [Katie Tubbs](mailto:katie.tubbs@doordash.com), [Gustavo Barbosa](mailto:gustavo.barbosa@doordash.com), [Seamus Creedon](mailto:seamus.creedon@doordash.com)  
Last Date Updated: Feb 17, 2026

---

## **1. Product Overview**

The Dx App Doorstep Returns M1 experience enables Dashers to pick up return items from customers' doorsteps and drop them off at merchant locations. This PRD focuses on the Dasher-facing workflow, covering the complete journey from accepting a return order to successfully completing the dropoff at the merchant, as well as handling edge cases when customers are unavailable or merchants decline returns.

This is the Dx counterpart to the Cx App Returns experience, ensuring Dashers have clear, step-by-step guidance through the return process while maintaining chain-of-custody and proper documentation via barcode scanning and receipt photography.

## **2. Product Scope**

* **Surface**  
  * Dx App (pickup + dropoff flow)
* **Device Type**  
  * iOS  
  * Android
* **Submarkets for Dx Returns M1**  
  * Tri-state area: submarket list [here](https://docs.google.com/spreadsheets/d/1NNZAKHNVbpJlafDZFS28KYvugx5CRkS0XKMKkpgOrvw/edit?usp=sharing)
  * NYC will only be enabled for employees
* **Cohorts for Dx Returns M1**
  * Dx that have completed 5+ Retail orders in L30D
* **Orders for Dx Returns M1**  
  * Only orders with a readable barcode from the original receipt
* **Dx Pay**  
  * Full Pay  
    * Happy path (successful pickup and dropoff)
    * Mx declines because of bad receipt/barcode  
    * Mx declines because does not abide by return policy  
  * Half Pay  
    * Cx does not show-up at doorstep

## **3. Product Artifacts**

* [Product Brief: Dx Doorstep Returns](https://docs.google.com/document/u/0/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg/edit)  
* [Dx App Figma](https://www.figma.com/design/l6MpRQIctwe3nCeUKVEMp7/26Q1-%7C-Dx-Return?node-id=1-67&p=f&t=DzGTkHHH8anqSpFo-0)
* Figma Exports: `/Figma/DxReturns-Figma/`

## **4. Success Metrics**

* 80% returns completion rate (Dx successfully completes pickup and dropoff)
* <5% customer no-show rate
* <10% merchant decline rate
* 95% of Dx report clear understanding of the return process

## **5. Project Milestones**

| Epic Story | Surface | JIRA Ticket | GTM Plan |
| :---- | :---- | :---- | :---- |
| **[Epic 1](#epic-1-pickup-from-customer)**: Pickup from Customer | **Dx App** | [DXR-68](https://doordash.atlassian.net/browse/DXR-68) | Subscale launch for Dx Returns |
| **[Epic 2](#epic-2-dropoff-at-merchant)**: Dropoff at Merchant | **Dx App** |  |  |
| **[Epic 3](#epic-3-customer-unavailable-flow)**: Customer Unavailable Flow | **Dx App** |  |  |
| **[Epic 4](#epic-4-merchant-decline-flow)**: Merchant Decline Flow | **Dx App** |  |  |
| **[Epic 5](#epic-5-cancel-return-flow)**: Cancel Return Flow | **Dx App** |  |  |

---

## **6. Requirements**

### **Epic 1 (Pickup from Customer):** As a Dx, I want clear guidance on how to pick up return items from a customer's doorstep, so I can confidently complete the pickup and proceed to the merchant dropoff.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **1.1** | **Order Assignment** | As a Dx, when I accept a return order, I want to see the customer's pickup address, pickup time window, and order value, so I know where to go and when. | Arrived at Cx - Default.png | **P0** |
| **1.2** | **Navigation to Customer** | As a Dx, I want a "Directions" button that opens my preferred navigation app, so I can easily navigate to the customer's address. | Arrived at Cx - Default.png | **P0** |
| **1.3** | **Customer Contact** | As a Dx, I want to see the customer's name and have options to call or text them, so I can communicate if needed. | Arrived at Cx - Default.png | **P0** |
| **1.4** | **Order Context** | As a Dx, I want to see a clear description stating "Return items for customer - Pick up items from the customer and return them to the store", so I understand this is a return order, not a regular delivery. | Arrived at Cx - Default.png | **P0** |
| **1.5** | **Arrival Confirmation** | As a Dx, when I arrive at the customer's location, I want to tap "Arrived at customer" to proceed to the pickup flow. | Arrived at Cx - Default.png | **P0** |
| **1.6** | **Customer Unavailable Option** | As a Dx, if the customer is not available at the pickup location, I want a clear way to report this and follow a guided flow. | Contact customer timer.png | **P0** |

---

### **Epic 2 (Dropoff at Merchant):** As a Dx, I want step-by-step guidance on how to complete the return at the merchant location, including barcode scanning, staff interaction, and receipt documentation, so I can successfully complete the return and get paid.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **2.1** | **Dropoff Screen Header** | As a Dx, when I arrive at the merchant, I want to see a clear header "Return at the checkout counter", so I know exactly where to go. | Return step 1.png | **P0** |
| **2.2** | **Step 1: Barcode Scanning** | As a Dx, I want the first step to be "Ask staff to scan the barcode" with a visual barcode display, so I can present it to the merchant staff. | Return step 1.png | **P0** |
| **2.3** | **Barcode Display** | As a Dx, I want to see a large, scannable barcode on my screen, so the merchant staff can easily scan it with their system. | Return step 1.png | **P0** |
| **2.4** | **Scan Complete Confirmation** | As a Dx, after the staff scans the barcode, I want to tap "Scan complete" to proceed to the next step. | Return step 1.png | **P0** |
| **2.5** | **Can't Scan Barcode Option** | As a Dx, if the barcode cannot be scanned, I want a "Can't scan barcode" button that provides alternative options or guidance. | Return step 1.png | **P1** |
| **2.6** | **Step 2: Review with Staff** | As a Dx, after barcode scanning, I want step 2 to expand showing "Review return with the staff" with instructions to "Give all the items to the staff. They'll let you know which items they can accept." | Return step 2.png | **P0** |
| **2.7** | **Return Accepted Button** | As a Dx, when the merchant accepts the return, I want to tap "Return accepted" to proceed to the receipt photo step. | Return step 2.png | **P0** |
| **2.8** | **Return Declined Button** | As a Dx, if the merchant declines the return, I want to tap "Return declined" to enter a guided flow for handling the declined return. | Return step 2.png | **P0** |
| **2.9** | **Step 3: Receipt Photo** | As a Dx, after the return is accepted, I want step 3 to expand showing "Take return receipt photo" with instructions to "Include all items and prices. Make sure the receipt is clear and readable." | Return step 3.png | **P0** |
| **2.10** | **Receipt Photo Examples** | As a Dx, I want to see visual examples of good (✓) and bad (✗) receipt photos, so I understand what quality is expected. | Return step 3.png | **P0** |
| **2.11** | **Take Photo Button** | As a Dx, I want a prominent "Take photo" button to capture the return receipt using my device camera. | Return step 3.png | **P0** |
| **2.12** | **Photo Review and Retake** | As a Dx, after taking a photo, I want to review it and have the option to retake if it's not clear. | Return step 3.png | **P1** |
| **2.13** | **Completion Confirmation** | As a Dx, after successfully completing all steps, I want clear confirmation that the return is complete and I will receive full pay. | N/A | **P0** |
| **2.14** | **Collapsible Steps** | As a Dx, I want completed steps to collapse (showing ✓) and the current step to expand, so I can focus on one task at a time. | Return step 2.png, Return step 3.png | **P0** |
| **2.15** | **Help/Info Icon** | As a Dx, I want a help icon (?) in the top right corner that provides additional guidance or support options. | Return step 1.png | **P1** |

---

### **Epic 3 (Customer Unavailable Flow):** As a Dx, when a customer is not available at the pickup location, I want a clear process to follow that protects my time while giving the customer a fair opportunity to complete the pickup.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **3.1** | **Unavailable Screen** | As a Dx, when the customer is not available, I want to see a screen titled "Customer is not available" with clear next steps. | Contact customer timer.png | **P0** |
| **3.2** | **Contact Customer Step** | As a Dx, I want step 1 to be "Contact [Customer Name]" with a 5:00 minute timer, so I know how long to wait. | Contact customer timer.png | **P0** |
| **3.3** | **Timer Display** | As a Dx, I want to see a countdown timer (5:00) displayed prominently, so I know exactly how long I need to wait. | Contact customer timer.png | **P0** |
| **3.4** | **Contact Instructions** | As a Dx, I want instructions stating "Call or text the customer and wait for the recommended time", so I understand what's expected. | Contact customer timer.png | **P0** |
| **3.5** | **Call Button** | As a Dx, I want a prominent red "Call" button to quickly call the customer. | Contact customer timer.png | **P0** |
| **3.6** | **Text Button** | As a Dx, I want a "Text" button to send a text message to the customer if calling is not convenient. | Contact customer timer.png | **P0** |
| **3.7** | **Confirm Pickup Button** | As a Dx, after waiting the recommended time, I want a "Confirm pickup" button to become enabled, allowing me to proceed if the customer doesn't respond. | Contact customer timer.png | **P0** |
| **3.8** | **Half Pay Confirmation** | As a Dx, when I confirm that the customer didn't show up, I want clear confirmation that I will receive half pay for my time. | N/A | **P0** |
| **3.9** | **Timer Completion** | As a Dx, I want the timer to count down to 0:00 before the "Confirm pickup" button becomes enabled, ensuring I wait the full required time. | Contact customer timeout.png | **P0** |

---

### **Epic 4 (Merchant Decline Flow):** As a Dx, when a merchant declines a return, I want clear guidance on what to do with the items and how to complete the order, so I can still receive appropriate compensation.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **4.1** | **Decline Reason Capture** | As a Dx, when I tap "Return declined", I want to be prompted to select or enter the reason the merchant declined the return (e.g., "Bad receipt/barcode", "Doesn't meet return policy", "Wrong items"). | N/A | **P1** |
| **4.2** | **Item Disposal Instructions** | As a Dx, after a merchant decline, I want clear instructions on what to do with the items (e.g., "Return items to customer" or "Dispose of items per policy"). | N/A | **P0** |
| **4.3** | **Full Pay Confirmation** | As a Dx, when a merchant declines the return, I want confirmation that I will still receive full pay since I completed the pickup and attempted the dropoff. | N/A | **P0** |
| **4.4** | **Photo Documentation** | As a Dx, I want to be prompted to take a photo of the declined return receipt or items as documentation. | N/A | **P1** |

---

### **Epic 5 (Cancel Return Flow):** As a Dx, when I need to cancel a return (e.g., customer requests cancellation, items are damaged), I want a clear process to follow that documents the cancellation and handles item disposal appropriately.

| Ref | Bucket | User Story | Mock | P(x) |
| ----- | ----- | ----- | ----- | ----- |
| **5.1** | **Cancel Screen Header** | As a Dx, when I initiate a cancellation, I want to see a clear header "Cancel the entire return", so I understand the action I'm taking. | Cancel return step 1.png | **P0** |
| **5.2** | **Step 1: Ask Staff to Cancel** | As a Dx, I want step 1 to be "Ask staff to cancel the return" with instructions "Do not give the items to the staff". | Cancel return step 1.png | **P0** |
| **5.3** | **Confirm Cancellation Button** | As a Dx, after informing the staff, I want to tap "Confirm" to proceed to the item disposal step. | Cancel return step 1.png | **P0** |
| **5.4** | **Step 2: Discard Items** | As a Dx, after confirming cancellation with staff, I want step 2 to expand showing "Discard all the items" with clear disposal instructions. | Cancel return step 2.png | **P0** |
| **5.5** | **Disposal Instructions** | As a Dx, I want detailed instructions: "Throw away all the items in a trash can or dumpster, if available. Do not leave them unattended. We may follow up to confirm how the items were thrown away. If you need help, contact Support." | Cancel return step 2.png | **P0** |
| **5.6** | **Disposal Illustration** | As a Dx, I want to see a visual illustration of proper item disposal (person throwing items in recycling bin), so I clearly understand the expectation. | Cancel return step 2.png | **P0** |
| **5.7** | **Done Button** | As a Dx, after disposing of the items, I want to tap "Done" to complete the cancellation process. | Cancel return step 2.png | **P0** |
| **5.8** | **Cancellation Confirmation** | As a Dx, after completing the cancellation flow, I want confirmation of the cancellation and information about my payment. | N/A | **P0** |
| **5.9** | **Support Contact Option** | As a Dx, throughout the cancellation flow, I want easy access to contact Support if I have questions or issues. | Cancel return step 2.png | **P1** |

---

## **7. Alternative Flows & Edge Cases**

### **7.1 Barcode Scanning Issues**

| Scenario | User Story | Solution |
| ----- | ----- | ----- |
| Barcode won't scan | As a Dx, if the merchant's scanner cannot read the barcode, I want alternative options like manual entry or scanning the receipt barcode instead. | Provide "Scan receipt instead" option that opens camera to scan receipt barcode directly | 
| No barcode available | As a Dx, if there's no barcode to scan, I want to be able to proceed with alternative verification methods. | Allow manual order number entry or Support escalation |

### **7.2 Receipt Photo Issues**

| Scenario | User Story | Solution |
| ----- | ----- | ----- |
| No receipt provided | As a Dx, if the merchant doesn't provide a return receipt, I want guidance on how to proceed. | Allow "No receipt provided" option with photo of items + explanation |
| Receipt is illegible | As a Dx, if the receipt photo is rejected for being unclear, I want to retake it or get guidance. | Provide photo quality check with retake option |

### **7.3 Item Condition Issues**

| Scenario | User Story | Solution |
| ----- | ----- | ----- |
| Items are damaged | As a Dx, if I notice items are damaged during pickup, I want to document this before proceeding. | Prompt for photo documentation at pickup with condition notes |
| Missing items | As a Dx, if the customer doesn't have all the items they're supposed to return, I want to report this. | Allow partial return completion with item count verification |

---

## **8. Technical Requirements**

### **8.1 Barcode Generation & Display**
* Generate unique barcode for each return order
* Display barcode in scannable format (Code 128 or similar)
* Ensure barcode is bright and high-contrast for easy scanning
* Support manual barcode number display for fallback

### **8.2 Photo Capture & Upload**
* Camera integration for receipt photography
* Photo quality validation (resolution, clarity, lighting)
* Secure photo upload to cloud storage
* Photo compression for efficient upload on cellular networks

### **8.3 Timer Functionality**
* 5-minute countdown timer for customer no-show scenarios
* Timer persists if app is backgrounded
* Timer completion enables "Confirm pickup" action

### **8.4 Navigation Integration**
* Deep link to device's default navigation app (Google Maps, Apple Maps, Waze)
* Pass destination coordinates for accurate routing

### **8.5 Communication Integration**
* Phone call integration using device dialer
* SMS/text messaging integration
* Mask customer phone numbers for privacy

### **8.6 Payment Calculation**
* Full pay for completed returns
* Full pay for merchant declines
* Half pay for customer no-shows
* Real-time payment calculation display

---

## **9. Open Questions & Future Considerations**

### **M1 Open Questions**
1. What happens if a Dx marks "Return accepted" but then can't get a clear receipt photo?
2. Should we allow Dx to cancel a return after picking up items from customer?
3. What's the escalation path if a merchant refuses to scan the barcode or accept the return?
4. Should we implement a "Report issue" button throughout the flow for unexpected scenarios?

### **Future M2+ Considerations**
1. **Multi-item returns**: Support for returning multiple items from different orders in one trip
2. **Batch returns**: Allow Dx to pick up returns from multiple customers in one route
3. **Return labels**: Support for merchants who require printed return labels
4. **Item verification**: Photo verification of items at pickup to match against order
5. **Merchant ratings**: Allow Dx to rate merchant cooperation and return process smoothness
6. **Return tracking**: Real-time updates to Cx app as Dx progresses through steps
7. **Automated receipt parsing**: OCR to extract return details from receipt photos
8. **In-app chat**: Direct messaging between Dx and Cx for coordination

---

## **10. Success Criteria & Launch Readiness**

### **Pre-Launch Checklist**
- [ ] All P0 requirements implemented and tested
- [ ] Barcode scanning tested with partner merchants
- [ ] Photo upload tested on low-bandwidth connections
- [ ] Timer functionality tested with app backgrounding
- [ ] Payment calculations verified for all scenarios
- [ ] Dx training materials created and distributed
- [ ] Support team trained on return escalation procedures
- [ ] Analytics instrumentation complete

### **Launch Metrics to Monitor**
* Return completion rate by Dx
* Customer no-show rate
* Merchant decline rate
* Average time to complete return flow
* Photo rejection rate
* Support ticket volume related to returns
* Dx satisfaction scores
* Payment accuracy (disputes/corrections needed)

---

## **11. Appendix**

### **Figma Screen Reference**
* `Arrived at Cx - Default.png` - Initial pickup screen with customer address and contact
* `Arrived at Cx - Scrolled up.png` - Pickup screen scrolled to show map
* `Return step 1.png` - Barcode scanning step at merchant
* `Return step 1 - Alt.png` - Alternative barcode view
* `Return step 2.png` - Review return with staff step
* `Return step 3.png` - Receipt photo capture step
* `Return step 4.png` - Return step 2 expanded view
* `Return step 5.png` - Return step 1 with barcode displayed
* `Contact customer timer.png` - Customer unavailable flow with timer
* `Contact customer timer-1.png` - Timer countdown in progress
* `Contact customer timeout.png` - Timer completed state
* `Cancel return step 1.png` - Cancel flow - ask staff to cancel
* `Cancel return step 2.png` - Cancel flow - discard items
* `Cancel return step 3.png` - Cancel flow - step 1 with Next button
* `Cancel return step 4.png` - Cancel flow - discard items expanded
* `Scan receipt instead.png` - Alternative barcode scanning via receipt
* `Zoom into photo.png` - Receipt photo zoom functionality

### **Related Documents**
* [PRD: Dx Doorstep Returns M1 (Cx App)](PRD_%20Dx%20Doorstep%20Returns%20M1.md)
* [Product Brief: Dx Doorstep Returns](https://docs.google.com/document/u/0/d/1sQMRGuVINcqRuYscaEJpacxKM4cmP6GEz9495WnVSLg/edit)
* [Dx App Figma](https://www.figma.com/design/l6MpRQIctwe3nCeUKVEMp7/26Q1-%7C-Dx-Return?node-id=1-67&p=f&t=DzGTkHHH8anqSpFo-0)
