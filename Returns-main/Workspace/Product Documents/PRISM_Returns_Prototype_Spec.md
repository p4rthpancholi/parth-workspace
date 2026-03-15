# PRISM Returns Prototype Spec — Cursor-Ready

Two-tab mobile prototype: **Cx App** | **Dx App**. Actions in one tab push to the other (state sync, badges). Verifiable flow: Cx photo + condition → Dx barcode + photos + geofence handover → OCR receipt → completion only on refund-to–Red-Card; Mx decline → M3 return-to-Cx.

---

## 1. End-to-end flow

1. **Cx Tab:** Cx opens Returns → taps **"Create Return"** → takes photo + selects condition → **"Submit Return"**. Backend creates return job; Dx tab gets badge + payload to Mx.
2. **Dx Tab:** Dx sees new job badge → **"Accept Job"** → app requests camera + location.
3. **Arrival:** Dx presses **"Arrived"** → app records geolocation; pushes ARRIVAL to Cx tab (e.g. **"Dasher arriving — ETA 4m"**).
4. **Swap at Cx:** Dx scans barcode. Success → push barcode result to Cx (item match). Failure → require manual SKU + close-up photo; push prompt to Cx to confirm if needed.
5. Dx captures **outside + inside** photos (EXIF + geo); thumbnails pushed to Cx in real time.
6. Dx uploads receipt image → OCR → result pushed to both: **"Return receipt detected"** or **"not_return_receipt"**.
7. Dx travels to Mx geofence; handover blocked until inside; then **"Hand over to Mx"** enabled.
8. At Mx, merchant API accept/decline → push to both. Accept → backend awaits refund webhook. Decline → M3: Dx **"Return to Cx"**; Cx sees **"Merchant declined — Dasher returning item"**.
9. Refund webhook confirms refund to Red Card → backend marks COMPLETED → push to both and archive.
10. TTL: no refund within 72h post-accept → manual_review; notify both (**"Refund not detected — manual review required"**).

---

## 2. Screen-by-screen UI spec (exact copy)

**Cx Tab**

- Returns home: **"Create Return"**; order summary; **"Condition: Select"** (dropdown).
- Photo step: **"Upload Photo"** (≥1 required); **"Condition: Select"**; **"Submit Return"** (disabled until photo + condition).
- Post-submit pill: **"Return submitted — waiting for Dx"**.
- Tracking: **"Dasher accepted return for Order #12345"**; **"Dasher arriving — ETA 4m"**; **"Item match"** (after barcode success); thumbnails for outside/inside; **"Return receipt detected"** or **"not_return_receipt"**; **"Merchant declined — Dasher returning item"**; **"Refund confirmed — return completed"**.
- Errors: **"Device clock out of sync — please enable automatic time"**; **"Conflict — manual review required"**.
- Sync: **"Synced"** | **"Sync pending"** | **"Conflict — manual review"** (banner/pill).

**Dx Tab**

- Task list: badge count; **"Accept Job"**; **"Skip"**.
- Post-accept: **"Arrived"** (records location); **"Scan Barcode"**; on fail: **"Barcode unreadable — take close-up photo"**; manual SKU + photo path.
- Photos: **"Take Outside Photo"**; **"Take Inside Photo"**; **"Hand over to Mx"** (disabled until inside geofence); error: **"You must be inside merchant area to hand over"**.
- Receipt: upload receipt → OCR result in UI.
- Mx decline: **"Return to Cx"**; capture Cx signature/photo; state **returned_to_customer**.
- Completion: **"Refund confirmed — return completed"**; **"Refund not detected — manual review required"** (esc).

---

## 3. State machine (states, transitions, failure branches)

**States:** `draft` | `submitted` | `dx_assigned` | `dx_en_route` | `at_cx_pickup` | `barcode_validated` | `photos_uploaded` | `en_route_to_mx` | `at_mx_geofence` | `handed_over` | `mx_accepted` | `mx_declined` | `returning_to_cx` | `returned_to_customer` | `refund_pending` | `completed` | `manual_review` | `cancelled` | `conflict`.

**Transitions:** draft → submitted (Cx Submit); submitted → dx_assigned (Dx Accept); dx_assigned → dx_en_route (Dx Arrived); dx_en_route → at_cx_pickup (Dx at Cx); at_cx_pickup → barcode_validated (barcode match) or manual_sku_required (barcode fail); barcode_validated → photos_uploaded (outside+inside); photos_uploaded → en_route_to_mx (Dx departs); en_route_to_mx → at_mx_geofence (GPS inside polygon); at_mx_geofence → handed_over (Dx Hand over); handed_over → mx_accepted | mx_declined (Mx API); mx_accepted → refund_pending → completed (refund webhook) or manual_review (72h TTL); mx_declined → returning_to_cx → returned_to_customer (M3 signature/photo). Any conflicting dual write → conflict.

---

## 4. API contract / events

**REST:** `POST /v1/returns` (create; body: order_id, condition, photo multipart + SHA256, metadata timestamp_utc, lat, lon, device_id). `GET /v1/returns/:id`. `POST /v1/returns/:id/arrival` (geo). `POST /v1/returns/:id/barcode` (symbology, value, confidence, matched_order_item_id|null). `POST /v1/returns/:id/photos` (outside/inside multipart + EXIF+geo; accuracy ≤50m). `POST /v1/returns/:id/receipt` (image → OCR). `POST /v1/returns/:id/handover` (lat, lon, accuracy; 400 if outside geofence). `POST /v1/returns/:id/return-to-cx` (signature/photo). Reject if device time skew >120s (422 **"Device clock out of sync — please enable automatic time"**).

**WebSocket** (per return_id): `return.created` | `dx.arrived` | `barcode.result` | `photos.uploaded` | `ocr.result` | `mx.decision` | `payment.refund` | `return.completed` | `return.esc` | `return.conflict`. Payloads include return_id, timestamp, and event-specific payload (e.g. barcode: {symbology, value, confidence, matched_order_item_id}; ocr: {type: "return_receipt"|"other", confidence, extracted_fields}; payment: return_id, refunded_amount, card_last4).

**Photo metadata:** `{ timestamp_utc, lat, lon, device_id }`; server checks accuracy ≤50m. **Payment webhook:** return_id or order_id, refunded_amount, card_last4, currency; match ±2% to mark completed.

---

## 5. Test cases

**Happy path (4):**  
H1 — Cx submits with photo+condition → Dx accepts → Dx arrives, scans barcode success, outside+inside photos → Dx inside geofence, hand over → Mx accept → receipt OCR ≥0.7 → refund webhook → both tabs show **"Refund confirmed — return completed"**.  
H2 — Same to Mx accept; no receipt; refund webhook within 72h → completed.  
H3 — Mx decline → M3: Dx **"Return to Cx"** → Cx signature/photo → both show returned_to_customer.  
H4 — Cx and Dx both see state updates within 3s; sync banner **"Synced"**.

**Edge cases (6):**  
E1 — Dx not in geofence: **"Hand over to Mx"** disabled; **"You must be inside merchant area to hand over"** on tap.  
E2 — Barcode fail: **"Barcode unreadable — take close-up photo"**; manual SKU + photo; Cx prompt to confirm; both tabs get barcode.result.  
E3 — OCR confidence <0.7: **"not_return_receipt"**; flow continues; no block.  
E4 — Refund webhook amount mismatch >2%: do not mark completed; manual_review; **"Refund not detected — manual review required"** both tabs.  
E5 — Cx cancels while Dx uploaded photos: conflict state; **"Conflict — manual review required"**; support ticket.  
E6 — Device time skew >120s on submit: 422 + **"Device clock out of sync — please enable automatic time"**.

---

*AC1–AC8 and implementation notes (geofence server-side, EXIF+geo, immutable evidence, sync ≤3s) as in PRISM prompt.*
