# FixNGo — REST API & Real-Time SignalR Documentation

> **DEPI (.NET Full Stack Track) Graduation Project**  
> **API Version:** `v1` (`/api/v1/...`) · **Specification:** OpenAPI `3.0.1` · **Real-Time Hub:** SignalR (`/hubs/app`)

---

## Related API Artifacts in This Folder

| File | Description |
|---|---|
| [`FixNGo_API_Documentation.md`](./FixNGo_API_Documentation.md) | Complete architectural guide, authentication lifecycle, request/response JSON schemas, error codes, and SignalR events (this document). |
| [`FixNGo_Endpoints_Catalog.md`](./FixNGo_Endpoints_Catalog.md) | Automated catalog of all **150+ HTTP routes** exported directly from ASP.NET Core Swagger/OpenAPI. |
| [`Authorization_RBAC_Matrix.md`](./Authorization_RBAC_Matrix.md) | Automated Role-Based Access Control (RBAC) verification matrix across `Anonymous`, `CarOwner`, `Mechanic`, `TowCaptain`, `ServiceCenter`, and `Admin`. |
| [`openapi.json`](./openapi.json) | Machine-readable **OpenAPI 3.0.1** specification (importable directly into Swagger Editor, Postman, or Insomnia). |
| [`FixNGo_Postman_Collection.json`](./FixNGo_Postman_Collection.json) | Ready-to-run **Postman Collection v2.1** with pre-configured `{{baseUrl}}` and automatic `{{accessToken}}` capture. |

When the server is running locally (`start.bat`), interactive **Swagger UI** is available at:  
**`http://localhost:5080/swagger`**

---

## 1. API Design Conventions

### 1.1 Authentication & Token Rotation
- All protected endpoints require an HTTP `Authorization` header with a short-lived HMAC-SHA256 **JWT Access Token** (`15 minutes` default):
  ```http
  Authorization: Bearer <accessToken>
  ```
- Long-lived **Refresh Tokens** (`30 days`) are stored as SHA-256 hashes in the `Sessions` table and rotated atomically via `POST /api/v1/auth/refresh`.
- Sensitive account mutations (enabling/disabling 2FA, regenerating recovery codes) support short-lived **Step-Up Tokens** (`POST /api/v1/auth/2fa/step-up`).

### 1.2 Role-Based Access Control (RBAC)
FixNGo enforces strict policy boundaries across five platform roles:
- **`CarOwner`** — Vehicle owners requesting roadside towing/repairs and booking service centers.
- **`Mechanic`** — Verified mobile mechanics receiving nearby breakdown offers and issuing itemized repair quotes.
- **`TowCaptain`** — Verified flatbed/wheel-lift tow operators handling emergency transport and drop-off.
- **`ServiceCenter`** — Verified maintenance workshops managing service catalogs, working hours, bays, technicians, bookings, and work orders.
- **`Admin`** — Platform operators reviewing KYC applications, moderating reviews, resolving payment reconciliations/emergencies, and configuring pricing.
- **`Provider` Policy** — Composite policy allowing `Mechanic`, `TowCaptain`, or `ServiceCenter`.

### 1.3 Monetary Amounts & Idempotency
- **Minor Units:** Every monetary field (`estimateMinor`, `totalMinor`, `subtotalMinor`, `serviceFeeMinor`, `amountMinor`, `balanceMinor`) is represented as an integer in **Egyptian Pound piasters (`1 EGP = 100 minor`)** to eliminate floating-point rounding errors.
- **Idempotency-Key:** Mutating endpoints (`POST /api/v1/requests`, `POST /api/v1/payments/invoices/{id}/pay`, `POST /api/v1/chat/threads/{id}/messages`) accept an `Idempotency-Key` header or DTO key so network retries never create duplicate requests or charges.

### 1.4 Standardized Error Envelope (RFC 7807 `ProblemDetails`)
Domain validation, illegal state transitions, and authorization errors return structured JSON:
```json
{
  "type": "https://fixngo.eg/problems/request.illegal_transition",
  "title": "Cannot transition from Completed to Cancelled.",
  "status": 409,
  "code": "request.illegal_transition",
  "traceId": "00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-00"
}
```

---

## 2. Module-by-Module Endpoint Reference

### 2.1 System & Health (`SystemController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/health` | Public | Liveness & database readiness check (`{"status":"ok","utc":"..."}`). |
| `GET` | `/api/v1/system/status` | Public | Returns setup status, active mode (`real`/`dummy`), version, and configured integrations (Maps, SMTP, Stripe). |

---

### 2.2 Authentication, Sessions & Two-Factor Security (`AuthController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `POST` | `/api/v1/auth/signup` | Public | Register a new `CarOwner`, `Mechanic`, `TowCaptain`, or `ServiceCenter` and dispatch verification OTP. |
| `POST` | `/api/v1/auth/verify-otp` | Public | Verify email/SMS OTP (`Signup`, `Login`, `Forgot`) and issue an authenticated session. |
| `POST` | `/api/v1/auth/resend-otp` | Public | Resend OTP with cooldown & attempt rate-limiting. |
| `POST` | `/api/v1/auth/login` | Public | Authenticate with email/phone + password; returns tokens directly or a `requiresTwoFactor` / `requiresOtp` challenge. |
| `POST` | `/api/v1/auth/login/verify-2fa` | Public | Complete login using TOTP authenticator code, SMS 2FA code, or backup recovery code. |
| `POST` | `/api/v1/auth/refresh` | Public | Rotate refresh token and issue a fresh JWT access token. |
| `POST` | `/api/v1/auth/logout` | Public | Revoke current refresh token session. |
| `GET` / `PUT` | `/api/v1/auth/me` | Bearer | Fetch or update current user profile, language (`en`/`ar`), and theme (`light`/`dark`). |
| `POST` | `/api/v1/auth/forgot-password` | Public | Dispatch password-reset OTP. |
| `POST` | `/api/v1/auth/reset-otp` | Public | Exchange verified reset OTP for a reset token (or 2FA challenge if enabled). |
| `POST` | `/api/v1/auth/reset-password` | Public | Set new password using verified reset token. |
| `POST` | `/api/v1/auth/change-password` | Bearer | Change password while authenticated and revoke other active sessions. |
| `GET` | `/api/v1/auth/sessions` | Bearer | List all active device sessions for the caller. |
| `DELETE` | `/api/v1/auth/sessions/{id}` | Bearer | Remotely revoke a specific session (emits `session.revoked` via SignalR). |
| `GET` | `/api/v1/auth/2fa/status` | Bearer | Query TOTP & SMS 2FA status and remaining recovery codes count. |
| `POST` | `/api/v1/auth/2fa/totp/setup` & `/enable` & `/disable` | Bearer | Provision QR secret, verify 6-digit TOTP code, issue recovery codes, or disable TOTP. |
| `POST` | `/api/v1/auth/2fa/sms/setup` & `/enable` & `/disable` | Bearer | Provision and verify SMS-based 2FA. |

**Sample `POST /api/v1/auth/login` Request & Response:**
```json
// Request
{
  "identifier": "owner@fixngo.test",
  "password": "StrongPassword@2026"
}

// Response (200 OK)
{
  "requiresTwoFactor": false,
  "requiresOtp": false,
  "auth": {
    "accessToken": "eyJhbGciOiJIUzI1NiIs...",
    "refreshToken": "8f1d7b3a...",
    "expiresAt": "2026-12-09T21:30:00Z",
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "fullName": "Youssef Sherif",
      "email": "owner@fixngo.test",
      "role": "CarOwner",
      "kycStatus": "None",
      "language": "ar",
      "theme": "dark"
    }
  }
}
```

---

### 2.3 Vehicles & Lookups (`VehicleController`, `LookupController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/api/v1/vehicles` | `CarOwner` | List owner's registered vehicles (primary vehicle first). |
| `POST` | `/api/v1/vehicles` | `CarOwner` | Add a vehicle (`make`, `model`, `year`, `plate`, `color`, `fuel`, `isPrimary`). |
| `PUT` / `DELETE` | `/api/v1/vehicles/{id}` | `CarOwner` | Update or remove a vehicle. |
| `POST` | `/api/v1/vehicles/{id}/primary` | `CarOwner` | Mark vehicle as primary for quick roadside dispatch. |
| `GET` | `/api/v1/lookups/bootstrap` | Bearer | Fetch service types, follow-up diagnostic questions, problem types, makes/models, banks, cancellation reasons, and active pricing rules. |
| `GET` | `/api/v1/lookups/geocode?q=` | Public | Places text search (Google Places API with Cairo deterministic fallback). |
| `GET` | `/api/v1/lookups/reverse-geocode?lat=&lng=` | Public | Coordinate-to-street address lookup. |
| `GET` | `/api/v1/lookups/route?originLat=&originLng=&destLat=&destLng=` | Public | Driving distance (km), ETA (minutes), and route polyline calculation. |

---

### 2.4 Roadside Requests, Smart Matching & Quotes (`RequestController`, `OfferController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `POST` | `/api/v1/requests/estimate` | Bearer | Preview transparent fare range (`lowMinor`, `highMinor`, `totalMinor`, `serviceFeeMinor`) before creating a request. |
| `POST` | `/api/v1/requests` | `CarOwner` | Create a roadside `Tow` or `Mechanic` request (auto-escalates to `P0` emergency priority if injury/accident answer is affirmative) and broadcast to nearby online KYC-approved providers. |
| `GET` | `/api/v1/requests` | Bearer | List requests scoped to caller (`CarOwner` sees own requests; `Provider` sees assigned/pending jobs; `Admin` sees all). |
| `GET` | `/api/v1/requests/{id}` | Bearer | Fetch enriched live request status, 7-step progress, provider GPS coordinates, distance, vehicle details, and invoice settlement state. |
| `GET` | `/api/v1/requests/{id}/timeline` | Bearer | Chronological audit trail of `RequestEvents`. |
| `GET` | `/api/v1/requests/{id}/candidates?sort=nearest` | Bearer | Ranked nearby online providers scored by distance, rating, experience, and response speed. |
| `POST` | `/api/v1/requests/{id}/offers` | `CarOwner` | Dispatch a direct offer to a selected candidate provider. |
| `GET` | `/api/v1/offers` | `Provider` | List active incoming offers for the logged-in Mechanic or Tow Captain. |
| `POST` | `/api/v1/offers/{id}/accept` | `Provider` | Accept an incoming offer (direct offers assign immediately; broadcast offers start a 60s customer confirmation window). |
| `POST` | `/api/v1/offers/{id}/decline` | `Provider` | Decline an offer with an optional reason. |
| `POST` | `/api/v1/requests/{id}/confirm-provider` | `CarOwner` | Confirm a broadcast-matched provider and lock assignment. |
| `POST` | `/api/v1/requests/{id}/pass-provider` | `CarOwner` | Pass on a pending broadcast match (auto-cancels after 3 strikes). |
| `POST` | `/api/v1/requests/{id}/status` | `Provider` | Advance job state (`Accepted` → `EnRoute` → `Arrived` → `Working` → `AwaitingPayment` → `Completed`). |
| `POST` | `/api/v1/requests/{id}/quotes` | `Provider` | Issue an itemized on-site quote (`calloutMinor`, `laborMinor`, `partsMinor`, `diagnosis`). |
| `POST` | `/api/v1/requests/{id}/quotes/{quoteId}/approve` | `CarOwner` | Approve the provider's quote before repair work begins. |
| `POST` | `/api/v1/requests/{id}/dispute` | `CarOwner` | Dispute an estimate and request a revised quote. |
| `POST` | `/api/v1/requests/{id}/cancel` | Bearer | Cancel an active pre-work request with a structured `reasonKey`. |

---

### 2.5 Payments, Stripe & Two-Party Cash Handshake (`PaymentController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/api/v1/payments/invoices/request/{requestId}` | Bearer | Ensure and return the itemized tax invoice for a request. |
| `POST` | `/api/v1/payments/invoices/{id}/pay` | Bearer | Initiate payment. Selecting `Cash` marks `CustomerCashConfirmed = true` (`Status = Pending`, `Invoice = Unpaid`) and notifies the provider in real time. |
| `POST` | `/api/v1/payments/invoices/{id}/confirm-cash` | `CarOwner` | Customer confirms selecting Cash payment and notifies the assigned provider. |
| `POST` | `/api/v1/payments/requests/{requestId}/confirm-cash-received` | `Provider` | **Provider Cash Handshake:** Assigned Mechanic/Captain confirms cash reached them -> marks invoice `Paid`, credits net earnings to provider wallet, closes request (`Completed`), and broadcasts live update to customer. |
| `POST` | `/api/v1/payments/invoices/{id}/confirm-cash-received` | `Provider` | Same two-party provider cash receipt confirmation by `invoiceId`. |
| `GET` | `/api/v1/payments/stripe/config` | Bearer | Returns Stripe configuration (`enabled`, `publishableKey`, `currency`). |
| `POST` | `/api/v1/payments/invoices/{id}/stripe/intent` | Bearer | Creates a Stripe `PaymentIntent` (`clientSecret`) for the embedded Payment Element. |
| `POST` | `/api/v1/payments/invoices/{id}/stripe/checkout-session` | Bearer | Creates a hosted Stripe Checkout Session URL. |
| `POST` | `/api/v1/payments/invoices/{id}/stripe/confirm` | Bearer | Verifies `paymentIntentId` / `checkoutSessionId` with Stripe, settles invoice `Paid`, credits provider wallet, **auto-completes the `ServiceRequest` (`Completed`)**, and notifies both parties in real time. |
| `POST` | `/api/v1/payments/stripe/webhook` | Public (HMAC) | Verifies `Stripe-Signature` HMAC-SHA256 webhook events (`payment_intent.succeeded`, `checkout.session.completed`) idempotently. |
| `GET` | `/api/v1/payments/wallet` | `Provider` | Fetch append-only provider wallet balance and ledger entries. |
| `GET` | `/api/v1/payments/earnings` | `Provider` | Fetch available balance, lifetime job earnings, completed jobs count, and rating summary. |
| `GET` / `POST` | `/api/v1/payments/banks` | Bearer | List or register verified Egyptian IBAN bank accounts. |
| `GET` / `POST` | `/api/v1/payments/withdrawals` | `Provider` | Request or track wallet payouts to default verified IBAN. |

---

### 2.6 Providers, Service Centers & Bookings (`ProviderController`, `CenterController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` / `PUT` | `/api/v1/providers/me` | `Provider` | View or update Mechanic / Tow Captain profile, truck details, and coverage radius. |
| `POST` | `/api/v1/providers/online` | `Provider` | Toggle online/offline duty status with live GPS coordinates. |
| `POST` | `/api/v1/providers/heartbeat` | `Provider` | Periodic live GPS location & availability heartbeat (broadcasts `location.updated`). |
| `POST` | `/api/v1/providers/kyc` | `Provider` | Submit KYC verification application with uploaded credential document IDs. |
| `GET` | `/api/v1/providers/{id}/public-profile` | Bearer | View verified provider badge, completed jobs, specialties, and customer reviews. |
| `GET` | `/api/v1/centers` & `/api/v1/centers/{id}` | Bearer | Browse verified service centers, ratings, starting prices, and services catalog. |
| `GET` | `/api/v1/centers/{id}/availability?serviceId=&day=` | Bearer | Compute real-time open booking slots from center working hours and bay capacity. |
| `POST` | `/api/v1/centers/bookings` | `CarOwner` | Book a scheduled maintenance slot (`BK-xxxx`). |
| `POST` | `/api/v1/center-admin/bookings/{id}/{confirm\|reject\|start\|complete}` | `ServiceCenter` | Workshop booking lifecycle management (automatically opens/advances `WorkOrder`). |
| `GET` / `POST` | `/api/v1/center-admin/services`, `/hours`, `/bays`, `/technicians`, `/work-orders` | `ServiceCenter` | Full workshop resource, bay assignment, technician, and work-order administration. |

---

### 2.7 Real-Time Chat, Reviews, Support, Files & Admin (`SocialController`, `SupportController`, `AdminController`)
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` / `POST` | `/api/v1/chat/threads` | Bearer | List or open participant-isolated chat threads scoped to an assigned request or booking. |
| `POST` | `/api/v1/chat/threads/{id}/messages` & `/location` | Bearer | Send real-time text or live GPS pin messages over SignalR. |
| `GET` / `POST` | `/api/v1/notifications` & `/read-all` | Bearer | Fetch in-app notifications and unread badge counts. |
| `POST` | `/api/v1/reviews/{provider\|center\|customer}/{id}` | Bearer | Submit optional post-completion 1–5 star reviews and recommendations. |
| `POST` | `/api/v1/support/sos` & `/safety` & `/tickets` | Bearer | Trigger P0 SOS emergency alert, file a safety incident report, or open a support ticket. |
| `POST` | `/api/v1/files/upload?purpose=` | Bearer | Upload validated images/PDFs (`kyc`, `request`, `chat`, `support`) and receive `fileId`. |
| `POST` | `/api/v1/files/token` & `GET /api/v1/files/{id}?ft=` | Bearer / Scoped | Mint short-lived (`10 min`) scoped download tokens enforcing strict ownership checks. |
| `GET` / `POST` | `/api/v1/admin/*` | `Admin` | Platform KPIs (`/dashboard`), User management, KYC approval (`/kyc/{id}/review`), Cash reconciliation (`/payment-reviews`), Emergency/Safety resolution, Review moderation, Pricing settings, and immutable Audit Logs (`/audit`). |

---

## 3. Real-Time WebSocket Events (SignalR Hub `/hubs/app`)

Clients connect to `/hubs/app` passing their JWT via `?access_token=<jwt>` (`accessTokenFactory`). Each authenticated user automatically joins `user:{userId}` and `role:{role}`.

| Event Name | Direction | Trigger & Payload Summary |
|---|---|---|
| `offer.new` | Server → Provider | New nearby or direct roadside request offer (`{ requestId, offerId, code }`). |
| `offer.accepted` | Server → CarOwner | Provider accepted offer / awaiting customer confirmation. |
| `request.updated` | Server → Both | Live request state transition (`EnRoute`, `Arrived`, `Working`, `AwaitingPayment`, `Completed`). |
| `payment.updated` | Server → Both | Live payment state change (`cash_selected`, `cash_settled`, `stripe_settled`, `paid`). |
| `location.updated` | Server → CarOwner | Live provider GPS coordinate update during active dispatch. |
| `chat.message` / `chat.typing` | Server ↔ Both | Instant chat message delivery and typing indicators within a thread. |
| `notification` | Server → User | Persisted in-app notification with role-aware `deepLink`. |
| `session.revoked` | Server → User | Immediate remote session termination when revoked from Security Center (`AD14`). |
