# **Figma Design Spec: Web Dx Doorstep Returns**

Author: [Parth Pancholi](mailto:parth.pancholi@doordash.com)
Last Updated: Mar 15, 2026

This document provides screen-by-screen design specifications for the new web pages needed to support Dx Doorstep Returns on doordash.com. Each screen includes layout, components, copy, states, and responsive behavior.

**Design Principles:**
- Match existing DoorDash web design system (typography, colors, spacing, components)
- Reuse existing web components wherever possible (address editor, map, order cards)
- Two-column layouts on desktop; single-column stacked on mobile web
- The returns flow uses a centered content panel (max-width ~600px) with an illustration on the left — consistent with existing web returns (see newreturn2.png, newreturn4.png)

**Reference: Existing Web Returns Visual Language:**
- DoorDash logo top-left, close (X) button top-left below logo
- Left side: colorful illustration of person handing/receiving items
- Right side: content panel with back arrow, heading, form elements, and CTA
- White background, DoorDash Red (#FF3008) CTAs, black text, gray secondary text

---

## Screen 1: Order Complete Page (Modified)

**Context:** This screen already exists (see `newreturn1.png`). The only modification is adding a Dx Returns awareness badge for eligible orders.

### Layout (Desktop — 1440px)

```
┌─────────────────────────────────────────────────────────┐
│  Order Complete                              [Best Buy] │
│  Sunday, March 15, 2026 at 2:28 PM                     │
│                                                         │
│  ● ─── ● ─── ● ─── ●  (order progress tracker)        │
│  Your order is complete. Enjoy!                         │
│                                                         │
│  ↓ Download receipt                                     │
│                                                         │
│  ┌─────────────────────────────────────────────────┐    │
│  │  Need to make a return?     [Start a return →]  │    │
│  │  Free drop-off or Dasher pick-up available       │    │
│  └─────────────────────────────────────────────────┘    │
│                                                         │
│  Your Dasher                            📞  💬         │
│  Brian                                                  │
│  ...                                                    │
└─────────────────────────────────────────────────────────┘
```

### Modifications from Existing

| Element | Current | New |
| :---- | :---- | :---- |
| Return CTA row | "Need to make a return?" + "Start a return" button | **No change** |
| Subtitle (NEW) | None | Add: "Free drop-off or Dasher pick-up available" in gray-500 below the CTA row. Only show when order is eligible for Dx pickup. |

### Copy

- **Subtitle (new):** "Free drop-off or Dasher pick-up available"
- Font: 14px, color: #6B7280 (gray-500)
- Only visible when `PreviewReturnOrder` returns Dx pickup as an eligible method

---

## Screen 2: Item Selection Page (No Changes)

**Context:** This screen already exists (see `newreturn2.png`). No changes required. Cx selects items to return with checkboxes.

Existing flow: "Which items do you want to return?" → item checkboxes → Submit button.

---

## Screen 3: Return Reason Modal (No Changes)

**Context:** This screen already exists (see `newreturn3.png`). No changes required. Modal with item name, quantity selector, issue dropdown, details field, and Continue button.

---

## Screen 4: Return Method Selection (NEW)

**Context:** This is the key new screen inserted between the return reason step and the return summary/checkout. On mobile, this is part of the Returns Items Page (Epic 3, ref 3.1).

### Layout (Desktop — 1440px)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│  🔴 DOORDASH                                                                │
│  ✕                                                                          │
│                                                                             │
│         ┌──────────────┐          ← Return items                            │
│         │              │          How would you like to                      │
│         │  [Illustration│          return your items?                        │
│         │   of person   │                                                   │
│         │   with Dasher │         ┌─────────────────────────────────────┐   │
│         │   at door]    │         │  ○  Return in store                 │   │
│         │              │         │     Free · Drop off at any Best Buy │   │
│         │              │         └─────────────────────────────────────┘   │
│         └──────────────┘                                                    │
│                                   ┌─────────────────────────────────────┐   │
│                                   │  ○  Dasher pick-up                  │   │
│                                   │     $4.99 · A Dasher picks up from  │   │
│                                   │     your door and returns to store  │   │
│                                   └─────────────────────────────────────┘   │
│                                                                             │
│                                   ┌─────────────────────────────────────┐   │
│                                   │          Continue                    │   │
│                                   └─────────────────────────────────────┘   │
│                                                                             │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Components

| Component | Spec |
| :---- | :---- |
| **Page layout** | Two-column: illustration (left, 40%), content panel (right, 60%). Matches existing web returns layout pattern. |
| **Back arrow** | ← icon, navigates back to return reason step. Preserves all selections. |
| **Breadcrumb** | "Return items" in gray-500 above heading (matches mobile "Return items" breadcrumb) |
| **Heading** | "How would you like to return your items?" — 24px, bold, black |
| **Method Card: Return in store** | Radio card with border. Unselected: 1px gray-300 border. Selected: 2px black border with filled radio. Label: "Return in store" (16px bold). Sublabel: "Free · Drop off at any [Merchant Name]" (14px gray-500). |
| **Method Card: Dasher pick-up** | Same radio card pattern. Label: "Dasher pick-up" (16px bold). Sublabel: "$X.99 · A Dasher picks up from your door and returns to store" (14px gray-500). |
| **Disabled State** | When Dx pickup is ineligible: card has gray-100 background, 1px gray-200 border, text is gray-400, radio is hidden, sublabel replaced with reason (e.g., "Not available for this order"). Not clickable. |
| **Continue CTA** | Full-width red button (#FF3008), white text, 16px bold, "Continue". Disabled (gray) until a method is selected. |
| **Illustration** | Reuse the existing returns illustration (person handing items, from newreturn2.png) or create a new variant showing a Dasher at a doorstep. |

### States

| State | Behavior |
| :---- | :---- |
| **Default** | "Return in store" is pre-selected. Continue is enabled. |
| **Dx pickup selected** | "Dasher pick-up" card gets selected border. Continue navigates to Dx Pickup Checkout (Screen 5). |
| **In-store selected** | "Return in store" card gets selected border. Continue navigates to existing Return Summary (newreturn4.png). |
| **Dx pickup unavailable** | "Dasher pick-up" card is disabled. Only "Return in store" is selectable. |
| **Both unavailable** | Edge case — show error state: "Returns are not currently available for this order. Please try again later." |

### Copy

| Element | Copy |
| :---- | :---- |
| Breadcrumb | "Return items" |
| Heading | "How would you like to return your items?" |
| In-store label | "Return in store" |
| In-store sublabel | "Free · Drop off at any [Merchant Name]" |
| Dx pickup label | "Dasher pick-up" |
| Dx pickup sublabel | "$X.99 · A Dasher picks up from your door and returns to store" |
| Disabled sublabel | "Not available for this order" / "Available for orders under $100" / "Dasher pick-up unavailable in your area" |
| CTA | "Continue" |

### Responsive (Mobile Web < 768px)

- Single column layout. Illustration hidden (or moved above the content as a smaller banner).
- Method cards stack vertically, full width.
- CTA is sticky at the bottom of the viewport.

---

## Screen 5: Dx Pickup Checkout (NEW)

**Context:** After selecting "Dasher pick-up", the Cx configures their pickup. This maps to mobile Epic 3, refs 3.4–3.8.

### Layout (Desktop — 1440px)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│  🔴 DOORDASH                                                                │
│  ✕                                                                          │
│                                                                             │
│         ┌──────────────┐          ← Return items                            │
│         │              │          Dasher pick-up                             │
│         │ [Illustration]│          A Dasher will pick up your items and      │
│         │              │          return them to Best Buy on your behalf.    │
│         │              │                                                    │
│         └──────────────┘          ┌─ Pickup address ──────────────────┐     │
│                                   │  📍 176 Huron St                  │     │
│                                   │     Brooklyn, NY 11222            │     │
│                                   │                        [Edit]     │     │
│                                   └───────────────────────────────────┘     │
│                                                                             │
│                                   ┌─ Pickup time ────────────────────┐     │
│                                   │  ⏱ ASAP (25–40 min)        ▾    │     │
│                                   └───────────────────────────────────┘     │
│                                                                             │
│                                   ┌─ Pickup instructions (optional) ─┐     │
│                                   │  Add instructions for Dasher...   │     │
│                                   └───────────────────────────────────┘     │
│                                                                             │
│                                   ─────────────────────────────────────     │
│                                   ▸ Items for return (1 item)               │
│                                   ─────────────────────────────────────     │
│                                                                             │
│                                   Refund summary                            │
│                                   1x Acer Chromebook 315        $149.00     │
│                                   ─────────────────────────────────────     │
│                                   Subtotal                      $149.00     │
│                                   Tax refund                     $15.64     │
│                                   Pickup fee ⓘ                   -$4.99     │
│                                   ─────────────────────────────────────     │
│                                   Total refund                  $159.65     │
│                                                                             │
│                                   Refund to: MasterCard ····6215            │
│                                   If your return is accepted by the         │
│                                   store, it can take up to 4 days for       │
│                                   the refund to process.                    │
│                                                                             │
│                                   ┌─────────────────────────────────────┐   │
│                                   │         Submit return                │   │
│                                   └─────────────────────────────────────┘   │
│                                                                             │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Components

| Component | Spec |
| :---- | :---- |
| **Back arrow** | ← icon, navigates back to method selection (Screen 4). Preserves all entered data. |
| **Breadcrumb** | "Return items" in gray-500 |
| **Heading** | "Dasher pick-up" — 24px, bold, black |
| **Subheading** | "A Dasher will pick up your items and return them to [Merchant] on your behalf." — 14px, gray-600 |
| **Pickup Address Section** | Section label: "Pickup address" (14px, gray-500, uppercase tracking). Address display: street, city/state/zip. Edit link: "Edit" in DoorDash Red. Clicking Edit opens the standard DoorDash web address editor modal (reuse existing checkout component). |
| **Pickup Time Section** | Section label: "Pickup time". Dropdown/selector with options: "ASAP (XX–XX min)" and scheduled time slots. Default: ASAP. Dropdown styled as a form select with chevron. Time slots from `GetDeliveryOptions`. |
| **Pickup Instructions** | Section label: "Pickup instructions (optional)". Text input, placeholder: "Add instructions for Dasher...", max 180 chars, char counter shown. |
| **Items Collapsible** | Collapsed by default. "Items for return (N items)" with expand chevron. Expanded: shows item image, name, quantity, price for each item. |
| **Refund Summary** | Line items: each item name + refund amount, Subtotal, Tax refund, Pickup fee (with ⓘ tooltip), divider, **Total refund** (bold). All amounts right-aligned. Pickup fee tooltip: "This fee covers the Dasher picking up your item and returning it to the store." |
| **Refund Method** | "Refund to: [Card Type] ····[last 4]" with card icon. |
| **Refund Timing** | "If your return is accepted by the store, it can take up to 4 days for the refund to process." — 12px, gray-500 |
| **Submit CTA** | Full-width red button, "Submit return". Shows loading spinner on click. Disabled if address validation fails. |

### States

| State | Behavior |
| :---- | :---- |
| **Default** | Address pre-filled, ASAP selected, items collapsed, CTA enabled |
| **Editing address** | Address editor modal opens (existing component). On save, re-validates submarket eligibility. If ineligible, inline error below address. |
| **Scheduled pickup** | When user opens time dropdown, shows time slots. Selected slot replaces ASAP text. |
| **Loading (submit)** | CTA shows spinner, text changes to "Submitting...", button disabled. All form fields disabled. |
| **Error (submit failed)** | Red error banner at top of content panel: "Something went wrong. Please try again." CTA re-enabled. |
| **Error (no longer eligible)** | Red error banner: "This order is no longer eligible for Dasher pick-up." CTA hidden. Show link: "Return in store instead". |

### Copy

| Element | Copy |
| :---- | :---- |
| Heading | "Dasher pick-up" |
| Subheading | "A Dasher will pick up your items and return them to [Merchant] on your behalf." |
| Address label | "Pickup address" |
| Address edit | "Edit" |
| Time label | "Pickup time" |
| ASAP option | "ASAP (XX–XX min)" |
| Instructions label | "Pickup instructions (optional)" |
| Instructions placeholder | "Add instructions for Dasher..." |
| Items toggle | "Items for return (N item/items)" |
| Pickup fee tooltip | "This fee covers the Dasher picking up your item and returning it to the store." |
| Refund method | "Refund to: [Card Type] ····[last 4]" |
| Refund timing | "If your return is accepted by the store, it can take up to 4 days for the refund to process." |
| Submit CTA | "Submit return" |
| Submit loading | "Submitting..." |
| Error generic | "Something went wrong. Please try again." |
| Error ineligible | "This order is no longer eligible for Dasher pick-up." |

### Responsive (Mobile Web < 768px)

- Single column, illustration hidden.
- All sections stack vertically.
- Submit CTA sticky at bottom of viewport.
- Address editor opens as full-screen modal on mobile web.

---

## Screen 6: Dx Return Tracking (NEW)

**Context:** After successful submission, Cx is taken to the tracking page. This is the web adaptation of mobile Epic 4. The desktop version uses a two-panel layout (map + status); mobile web stacks them.

### Layout (Desktop — 1440px)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│  🔴 DOORDASH                                                    [Account ▾] │
│                                                                              │
│  ┌─────────────────────────────────┬────────────────────────────────────┐    │
│  │                                 │                                    │    │
│  │                                 │  Dasher is heading to you          │    │
│  │         [LIVE MAP]              │  Arriving in 12–18 min             │    │
│  │                                 │                                    │    │
│  │    🚗 → · · · · · → 📍        │  ─────────────────────────────────  │    │
│  │                                 │                                    │    │
│  │   Dasher location               │  Your Dasher                       │    │
│  │   updates every 5s              │  ┌──────────────────────────────┐  │    │
│  │                                 │  │  🟢 Brian M.       📞  💬  │  │    │
│  │                                 │  └──────────────────────────────┘  │    │
│  │                                 │                                    │    │
│  │                                 │  Pickup address                    │    │
│  │                                 │  176 Huron St, Brooklyn, NY 11222  │    │
│  │                                 │                                    │    │
│  │                                 │  ─────────────────────────────────  │    │
│  │                                 │                                    │    │
│  │                                 │  Return progress                   │    │
│  │                                 │  ● Pickup confirmed        2:28 PM │    │
│  │                                 │  ● Dasher heading to you   2:35 PM │    │
│  │                                 │  ○ Dasher picks up items           │    │
│  │                                 │  ○ Heading to Best Buy             │    │
│  │                                 │  ○ Return complete                 │    │
│  │                                 │                                    │    │
│  │                                 │  ▸ Items being returned (1 item)   │    │
│  │                                 │                                    │    │
│  │                                 │  Need help?                        │    │
│  │                                 │  [Cancel return]  [Get help]       │    │
│  │                                 │                                    │    │
│  └─────────────────────────────────┴────────────────────────────────────┘    │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Components

| Component | Spec |
| :---- | :---- |
| **Page layout** | Two-panel: Map (left, 55%) + Status card (right, 45%). Full viewport height below nav. No illustration — map replaces it. |
| **Navigation bar** | Standard DoorDash web nav (logo, account). No close button — this is a full page, not a modal. |
| **Map panel** | Live map (reuse existing OTS web map component). Shows: Dasher location icon (car/scooter), customer location pin, merchant location pin, route line. Dasher icon updates every 5 seconds via WebSocket. Map auto-centers on the relevant leg (Dx→Cx during pickup, Dx→Mx during dropoff). |
| **Status heading** | Dynamic based on state (see States table below). Large text: 20px bold. Subtext: ETA or contextual info, 14px gray-600. |
| **Dasher card** | Rounded card with: Dasher photo (40px circle), Dasher first name + last initial, phone icon (opens `tel:` link), message icon (opens SMS via masked number). Only shown after Dx assignment. On desktop: consider showing phone/message only on hover, or always visible. |
| **Pickup address** | "Pickup address" label (12px gray-500 uppercase) + address text (14px black). |
| **Return progress stepper** | Vertical stepper with 5 steps. Completed steps: filled circle (●) + green color + timestamp. Current step: filled circle (●) + black/bold. Future steps: empty circle (○) + gray. Steps: (1) Pickup confirmed, (2) Dasher heading to you, (3) Dasher picks up items, (4) Heading to [Merchant], (5) Return complete. |
| **Items collapsible** | Same as Screen 5. "Items being returned (N item/items)" with expand chevron. |
| **Help section** | "Need help?" label. Two text links: "Cancel return" (red, if cancellation is allowed) and "Get help" (gray, opens Help center). |

### States

| State | Heading | Subtext | Map Focus | Dasher Card | Cancel Visible |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Pickup confirmed** | "Pickup confirmed" | "Looking for a Dasher..." or "Your Dasher will arrive in XX–XX min" | Customer location | Hidden until assigned, then shown | Yes |
| **Heading to you** | "Dasher is heading to you" | "Arriving in XX–XX min" | Dx → Cx route | Shown | Yes |
| **Dasher arrived** | "Dasher has arrived" | "Hand your items to the Dasher" | Cx location zoomed | Shown | No (too late) |
| **Items picked up** | "Dasher picked up your items" | "Heading to [Merchant]" | Dx → Mx route | Shown (no contact) | No |
| **Heading to store** | "Heading to [Merchant]" | "Arriving at store in XX min" | Dx → Mx route | Shown (no contact) | No |
| **At store** | "At [Merchant]" | "Returning your items" | Mx location zoomed | Hidden | No |
| **Return complete** | "Return complete ✓" | "Refund of $X.XX issued to [Card ····XXXX]" | Mx location | Hidden | No |
| **Dx cancelled (no-show)** | "Pickup cancelled" | "The Dasher was unable to reach you" | Cx location | Hidden | No |
| **Mx declined** | "Return not accepted by store" | "Your refund will still be processed" | Mx location | Hidden | No |
| **No Dx available** | "We couldn't find a Dasher" | "No Dashers available right now" | Cx location | Hidden | No |

### Copy (by state)

| State | Heading | Subtext | Additional |
| :---- | :---- | :---- | :---- |
| Pickup confirmed (no Dx yet) | "Pickup confirmed" | "We're looking for a Dasher to pick up your items." | — |
| Pickup confirmed (Dx assigned) | "Pickup confirmed" | "Your Dasher will arrive in XX–XX min" | — |
| Heading to you | "Dasher is heading to you" | "Arriving in XX–XX min" | — |
| Dasher arrived | "Dasher has arrived" | "Hand your items to the Dasher" | Timer: "Waiting for you — X:XX remaining" |
| Items picked up | "Dasher picked up your items" | "Heading to [Merchant Name]" | — |
| Heading to store | "Heading to [Merchant Name]" | "Arriving at store in XX min" | — |
| At store | "At [Merchant Name]" | "Returning your items — this may take a few minutes" | — |
| Return complete | "Return complete" | "Your refund of $X.XX has been issued to [Card ····XXXX]. It can take up to 4 days to process." | CTA: "View refund details" |
| Dx cancelled | "Pickup cancelled" | "The Dasher was unable to reach you. You can start a new return or return in store." | CTAs: "Start a new return" / "Return in store" |
| Mx declined | "Return not accepted by store" | "The store was unable to accept your return. Your refund of $X.XX will still be processed." | — |
| No Dx available | "We couldn't find a Dasher" | "No Dashers are available for pickup right now. You can try again later or return in store for free." | CTAs: "Try again" / "Return in store instead" |

### Responsive (Mobile Web < 768px)

```
┌──────────────────────────┐
│  🔴 DOORDASH             │
│                          │
│  ┌──────────────────────┐│
│  │                      ││
│  │     [LIVE MAP]       ││
│  │     (40vh height)    ││
│  │                      ││
│  └──────────────────────┘│
│                          │
│  Dasher is heading to you│
│  Arriving in 12–18 min   │
│                          │
│  🟢 Brian M.    📞  💬 │
│                          │
│  ● Pickup confirmed      │
│  ● Heading to you        │
│  ○ Picks up items        │
│  ○ Heading to store      │
│  ○ Return complete       │
│                          │
│  ▸ Items (1 item)        │
│                          │
│  [Cancel return] [Help]  │
└──────────────────────────┘
```

- Map takes 40% of viewport height, pinned to top.
- Status card scrolls below.
- Dasher contact buttons are always visible (not hover-gated on mobile).

---

## Screen 7: Return Complete on Order Details (MODIFIED)

**Context:** After the return completes, the Order Complete / Order Details page should reflect the Dx return outcome. This adapts the existing page (see `pastreturn.png` for the in-store version).

### Layout (Desktop)

```
┌─────────────────────────────────────────────────────────┐
│  Order Complete                              [Best Buy] │
│  Sunday, March 15, 2026 at 2:28 PM                     │
│                                                         │
│  ● ─── ● ─── ● ─── ●  (order progress tracker)        │
│  Your order is complete. Enjoy!                         │
│                                                         │
│  ┌─────────────────────────────────────────────────┐    │
│  │  ✓ Return complete                              │    │
│  │  Refund of $159.65 issued to MasterCard ····6215│    │
│  │  [View return details]                          │    │
│  └─────────────────────────────────────────────────┘    │
│                                                         │
│  Return timeline                                        │
│  ● Return requested              Mar 15, 2:30 PM       │
│  ● Dasher picked up items        Mar 15, 3:05 PM       │
│  ● Returned to Best Buy          Mar 15, 3:42 PM       │
│  ● Refund issued                 Mar 15, 3:45 PM       │
│                                                         │
│  ↓ Download receipt                                     │
│  ...                                                    │
│                                                         │
│  Subtotal                                    $174.99    │
│  Estimated Tax                                $18.02    │
│  Delivery Fee                        $1.49    $0.00     │
│  Service Fee                         $7.99    $0.00     │
│  Dasher Tip                                    $5.00    │
│  Total                                       $198.01    │
│  Refund                                     -$159.65    │
│  Pickup Fee                                    $4.99    │
│                                                         │
│  Refund Issued                                          │
│  ┌─────────────────────────────────────────────────┐    │
│  │  Refund Amount: $159.65                         │    │
│  │  Issued to: MasterCard ····6215            💳  │    │
│  │  Date issued: Mar 15, 2026                      │    │
│  └─────────────────────────────────────────────────┘    │
│                                                         │
│  If a DoorDash charge is pending on your statement,     │
│  it will be removed within 24 hours.                    │
│  Charges will be refunded to your original payment      │
│  method.                                                │
└─────────────────────────────────────────────────────────┘
```

### Modifications from Existing (`pastreturn.png`)

| Element | Current (In-Store Return) | New (Dx Return) |
| :---- | :---- | :---- |
| Return banner | "Return has been started" + "Show barcode" CTA | "Return complete" (green ✓) + refund amount + "View return details" link |
| Return banner (in-progress) | "Return has been started" + "Show barcode" | "Dasher is returning your items" + "Track return" link (goes to Screen 6) |
| Return timeline (NEW) | Does not exist | 4-step visual timeline with timestamps (see layout above) |
| Refund line item | "Refund -$0.09" | "Refund -$159.65" (actual refund amount) |
| Pickup fee (NEW) | Does not exist | "Pickup Fee $4.99" line item in price breakdown |
| Refund Issued card | Shows refund amount, card, date | Same, but with higher refund amount |

### Copy

| Element | Copy |
| :---- | :---- |
| Banner heading (complete) | "Return complete" |
| Banner subtext (complete) | "Refund of $X.XX issued to [Card ····XXXX]" |
| Banner CTA (complete) | "View return details" |
| Banner heading (in-progress) | "Dasher is returning your items" |
| Banner subtext (in-progress) | "Return items by MM/DD/YYYY to any [Merchant]" (for in-store) or "Track your Dasher's progress" (for Dx) |
| Banner CTA (in-progress) | "Track return" |
| Timeline step 1 | "Return requested" |
| Timeline step 2 | "Dasher picked up items" |
| Timeline step 3 | "Returned to [Merchant]" |
| Timeline step 4 | "Refund issued" |

---

## Screen 8: Cancellation Modal (NEW)

**Context:** When Cx clicks "Cancel return" on the tracking page.

### Layout

```
┌──────────────────────────────────────┐
│  ✕                                   │
│                                      │
│  Cancel your return?                 │
│                                      │
│  [If before Dx assignment:]          │
│  Your return will be cancelled.      │
│  You can still return your items     │
│  in store for free.                  │
│                                      │
│  [If after Dx assignment:]           │
│  Your Dasher is already on the way.  │
│  Cancelling means the Dasher will    │
│  not pick up your items. You can     │
│  still return in store for free.     │
│                                      │
│  ┌────────────────────────────────┐  │
│  │       Cancel return            │  │
│  └────────────────────────────────┘  │
│                                      │
│  Keep return                         │
│                                      │
└──────────────────────────────────────┘
```

### Components

| Component | Spec |
| :---- | :---- |
| **Modal** | Centered modal, max-width 480px, white background, rounded corners, overlay backdrop. |
| **Close icon** | ✕ top-right, closes modal without action. |
| **Heading** | "Cancel your return?" — 20px bold |
| **Body** | Context-dependent copy (see above) — 14px, gray-600 |
| **Cancel CTA** | Full-width red button, "Cancel return" |
| **Keep link** | Centered text link below CTA, "Keep return" — 14px, gray-600, underline on hover. Closes modal. |

---

## Design Token Reference

| Token | Value | Usage |
| :---- | :---- | :---- |
| `color-red-500` | #FF3008 | Primary CTAs, DoorDash brand |
| `color-black` | #191919 | Headings, primary text |
| `color-gray-600` | #4B5563 | Body text, subheadings |
| `color-gray-500` | #6B7280 | Secondary text, breadcrumbs |
| `color-gray-400` | #9CA3AF | Disabled text |
| `color-gray-300` | #D1D5DB | Borders (unselected) |
| `color-gray-200` | #E5E7EB | Borders (disabled) |
| `color-gray-100` | #F3F4F6 | Disabled backgrounds |
| `color-green-500` | #10B981 | Success states, completed steps |
| `color-white` | #FFFFFF | Backgrounds, CTA text |
| `font-heading-xl` | 24px / 700 | Page headings |
| `font-heading-lg` | 20px / 700 | Modal headings, status text |
| `font-body` | 14px / 400 | Body text |
| `font-body-bold` | 14px / 700 | Card labels, emphasis |
| `font-caption` | 12px / 400 | Labels, timestamps, fine print |
| `radius-card` | 12px | Cards, modals |
| `radius-button` | 8px | CTAs |
| `spacing-section` | 24px | Between sections |
| `spacing-element` | 16px | Between elements within a section |
| `spacing-tight` | 8px | Between label and content |

---

## Flow Diagram

```
                    Existing Web Flow
                    ─────────────────
                         │
                    Order Complete
                    (newreturn1.png)
                         │
                   "Start a return"
                         │
                    Item Selection
                    (newreturn2.png)
                         │
                    Return Reason
                    (newreturn3.png)
                         │
                ┌────────┴────────┐
                │    NEW SCREEN   │
                │                 │
           Screen 4:              │
      Return Method Selection     │
                │                 │
        ┌───────┴───────┐         │
        │               │         │
   "Return in       "Dasher       │
    store"          pick-up"      │
        │               │         │
   Return Summary   Screen 5:    │
   (newreturn4.png) Dx Pickup    │
        │           Checkout     │
        │               │         │
   Show barcode    "Submit return" │
   at store             │         │
                   Screen 6:      │
                   Dx Return      │
                   Tracking       │
                        │         │
                   Screen 7:      │
                   Return Complete│
                   (Order Details)│
                        │         │
                    ────┴────     │
                                  │
```

---

## Accessibility Requirements

| Requirement | Spec |
| :---- | :---- |
| **Keyboard navigation** | All interactive elements (cards, buttons, links, dropdowns) must be focusable and operable via keyboard. Tab order follows visual order. |
| **Screen reader** | Method cards use `role="radio"` within a `role="radiogroup"`. Status updates on tracking page use `aria-live="polite"` for dynamic content. Map is decorative (`aria-hidden="true"`) with status conveyed via text. |
| **Color contrast** | All text meets WCAG 2.1 AA contrast ratios (4.5:1 for normal text, 3:1 for large text). Disabled states meet 3:1. |
| **Focus indicators** | Visible focus ring on all interactive elements. |
| **Motion** | Map animations respect `prefers-reduced-motion`. If reduced motion, show static map with markers (no animation). |
| **Touch targets** | All interactive elements ≥44px height on mobile web. |
