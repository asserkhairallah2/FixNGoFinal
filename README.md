# FixNGo — Integrated Vehicle Roadside Assistance & Car Care Platform

> **Digital Egypt Pioneers Initiative (DEPI) — .NET Full Stack Track Graduation Project**  
> **منصة متكاملة لخدمات الإنقاذ الفوري على الطريق، الميكانيكي المتنقل، وحجز مراكز الصيانة المعتمدة في مصر**

---

## Graduation Project Deliverables Index (فهرس متطلبات تسليم المشروع)

All required graduation deliverables are organized in dedicated top-level folders inside this single repository:

| # | Required Deliverable | Repository Location | Contents |
|---|---|---|---|
| **1** | **Source Code (Backend & Frontend)** | [`src/`](./src/) · [`client/`](./client/) · [`tests/`](./tests/) | Complete ASP.NET Core 8 Clean Architecture Backend (`Domain`, `Application`, `Infrastructure`, `Web`, `Cli`), React 18 + Vite 6 + Tailwind Frontend (143 bilingual screens), and 88 automated tests. |
| **2** | **Database Files (Scripts, Migrations & ERD)** | [`database/`](./database/) | Visual ERD ([`FixNGo_ERD.png`](./database/erd/FixNGo_ERD.png), [`SVG`](./database/erd/FixNGo_ERD.svg), [`PDF`](./database/erd/FixNGo_ERD.pdf)), 61-table Data Dictionary ([`FixNGo_Database_Design.md`](./database/erd/FixNGo_Database_Design.md)), EF Core 8 Migrations ([`database/migrations/`](./database/migrations/) & [`src/FixNGo.Infrastructure/Migrations/`](./src/FixNGo.Infrastructure/Migrations/)), and SQL Server / SQLite DDL + Seed scripts ([`database/scripts/`](./database/scripts/)). |
| **3** | **Project Documentation (PDF)** | [`documentation/FixNGo_Project_Documentation_SRS.pdf`](./documentation/FixNGo_Project_Documentation_SRS.pdf) | Official 20-page Software Requirements Specification (SRS) detailing project idea, problem statement, objectives, user classes, functional (`FR-01`..`FR-45`) and non-functional (`NFR-01`..`NFR-18`) requirements. |
| **4** | **API Documentation** | [`api-documentation/`](./api-documentation/) | Module-by-module REST & SignalR Guide ([`FixNGo_API_Documentation.md`](./api-documentation/FixNGo_API_Documentation.md)), 150+ Endpoint Catalog ([`FixNGo_Endpoints_Catalog.md`](./api-documentation/FixNGo_Endpoints_Catalog.md)), RBAC Matrix ([`Authorization_RBAC_Matrix.md`](./api-documentation/Authorization_RBAC_Matrix.md)), [`openapi.json`](./api-documentation/openapi.json), and [`FixNGo_Postman_Collection.json`](./api-documentation/FixNGo_Postman_Collection.json). |
| **5** | **README.md** | [`README.md`](./README.md) | Project description, architecture, technologies used, prerequisites, and step-by-step installation & execution guide. |
| **6** | **Project Presentation (PPTX)** | [`presentation/FixNGo_Final_Presentation.pptx`](./presentation/FixNGo_Final_Presentation.pptx) | Official 18-slide graduation presentation covering problem statement, platform value proposition, architecture, workflows, business model, and roadmap. |

---

## 1. Project Overview & Problem Statement

When a vehicle breaks down unexpectedly on highways or late at night, drivers face three major pain points:
1. **Uncertain Wait & Safety Risk:** Calling unverified numbers from random social groups with no identity verification (KYC) or real-time arrival ETA.
2. **Unregulated Bargaining & Surprise Invoices:** Tow operators and workshops often quote arbitrary prices under distress or start repairs without pre-approved itemized estimates.
3. **Fragmented Maintenance Experience:** Zero continuity between emergency roadside towing, on-site mobile repairs, and scheduled workshop maintenance history.

**FixNGo** solves this end-to-end in a unified bilingual (**Arabic RTL & English LTR**, **Dark & Light**) platform connecting **Car Owners** with KYC-verified **Tow Captains**, **Mobile Mechanics**, and **Certified Service Centers** — backed by transparent EGP fare estimation, mandatory customer-approved quotes before repair work begins, real-time GPS & SignalR tracking, two-party Cash receipt confirmation, and instant online Stripe checkout.

---

## 2. Core Platform Features (Across 5 User Roles)

### Car Owner (`C01`–`C43`)
- **Multi-Vehicle Digital Garage:** Register vehicles (make, model, year, Egyptian plate, fuel type) with per-vehicle service history.
- **Guided Emergency Request Wizard:** Diagnostic follow-up questions that automatically escalate accidents/injuries to **P0 Emergency Priority** and recommend Flatbed Tow, Wheel-Lift Tow, or Mobile Mechanic.
- **Smart Nearby Provider Matching:** Ranks online KYC-approved providers by Haversine/driving distance, ETA, rating, and completed jobs — supporting both direct dispatch and broadcast matching with a 60-second confirmation window.
- **Live GPS Tracking & In-App Communication:** 7-step real-time status tracker, live map markers, participant-isolated real-time SignalR chat, live pin sharing, and direct call integration.
- **Transparent Pre-Approved Quotes:** Review itemized `Callout + Labor + Spare Parts + Platform Fee` estimates (`Approve` or `Dispute`) before any repair starts.
- **Service Center Discovery & Slot Booking:** Search & filter verified workshops, inspect real-time bay availability slots, book/reschedule appointments, and track workshop work orders.
- **Dual Payment Engine (Stripe & Two-Party Cash Handshake):**
  - **Stripe Online Checkout:** Embedded Payment Element + Hosted Checkout + HMAC-SHA256 Webhook that settles the invoice, credits the provider's wallet, and **automatically closes the request (`Completed`) in real time** for both parties.
  - **Verified Cash Handshake:** Selecting Cash immediately alerts the assigned provider, requiring the provider to confirm cash receipt before settling the invoice and closing the request.
  - **Optional Post-Trip Rating:** Requests close immediately upon payment settlement without forcing a rating; 1–5 star reviews remain optional.

### Mobile Mechanic (`M01`–`M15`) & Tow Captain (`T01`–`T15`)
- **Duty Console & Live Offer Dispatch:** Go online/offline with GPS heartbeats, inspect incoming requests & customer profiles, and accept/decline offers with optimistic concurrency protection.
- **Structured Field Workflows:** Step-by-step arrival, safety/unloading checklists, itemized quote builder, real-time payment notifications, and 1-tap cash receipt confirmation.
- **Append-Only Wallet & Egyptian Bank Payouts:** Real-time net earnings ledger, verified Egyptian IBAN accounts (NBE, Banque Misr, CIB, AlexBank, QNB), and tracked withdrawal requests.

### Service Center (`SC01`–`SC17`)
- **Workshop Operations Suite:** Manage service catalog & pricing, weekly working hours, workshop bays, technicians, incoming bookings (`Confirm` / `Reject` / `Start` / `Complete`), work-order bay/technician assignments, and revenue reports.

### Platform Admin (`AD01`–`AD18`) & Cross-Role Security (`SH01`–`SH21`)
- **Governance & Operations Console:** Real-time KPIs, KYC document review queue (`Approve` / `ChangesNeeded` / `Reject`), cash payment reconciliation (`PaymentReviews`), SOS emergency & safety report resolution, review moderation, dynamic platform pricing versioning, and immutable `AuditLogs`.
- **Enterprise Account Security:** JWT + Refresh Token rotation, **TOTP Authenticator App 2FA**, **SMS OTP 2FA**, single-use **Recovery Codes**, **Step-Up Authentication**, and remote multi-device session revocation.

---

## 3. System Architecture (4-Layer Clean Architecture)

```mermaid
flowchart TB
    subgraph Client["Presentation & Client Layer"]
        SPA["React 18 + Vite 6 + Tailwind CSS\n143 Bilingual (AR/EN) Dark/Light Screens + Landing Page"]
        MVC["ASP.NET Core 8 MVC Razor Views\nTagHelpers · ViewComponents · /mvc/centers · /mvc/architecture"]
    end

    subgraph Web["src/FixNGo.Web — Host, REST API & Real-Time Layer"]
        CTRL["13 API & MVC Controllers (/api/v1/*)\nJWT Auth · RBAC Policies · Idempotency · RFC 7807 ProblemDetails"]
        HUB["SignalR WebSocket Hub (/hubs/app)\nLive Dispatch · Payment Sync · Chat · GPS"]
        WORK["Hosted Background Workers\nWithdrawalWorker · DeletionWorker · StaleGpsWorker"]
    end

    subgraph App["src/FixNGo.Application — Use-Case & Port Layer"]
        SVC["18 Application Services & Interfaces\nDTOs · AutoMapper · FluentValidation"]
    end

    subgraph Domain["src/FixNGo.Domain — Enterprise Core (Zero External Dependencies)"]
        DOM["60 Domain Entities · Value Objects · Enums\n5 Declarative Finite-State Machines · Domain Rules"]
    end

    subgraph Infra["src/FixNGo.Infrastructure — Persistence & External Adapters"]
        EF["EF Core 8 AppDbContext · 60 Entity Configurations\nRepository & Unit of Work · Migrations"]
        EXT["Adapters: Stripe Payments · Zoho SMTP · Google Maps / Cairo Geo · LocalFileStore"]
        DB[("SQL Server / SQLite WAL\n61 Relational Tables")]
    end

    SPA <-->|HTTPS JSON + SignalR WS| CTRL
    SPA <-->|WebSocket| HUB
    MVC --> CTRL
    CTRL --> SVC
    HUB --> SVC
    WORK --> SVC
    SVC --> DOM
    SVC <--> EF
    SVC <--> EXT
    EF --> DB
```

### Entity Relationship Diagram Preview
![FixNGo Database ERD](./database/erd/FixNGo_ERD.png)
*(Full interactive schema & 61-table data dictionary available in [`database/erd/FixNGo_Database_Design.md`](./database/erd/FixNGo_Database_Design.md).)*

---

## 4. Technologies Used

| Category | Technologies |
|---|---|
| **Backend Framework** | **.NET 8 (C# 12)**, **ASP.NET Core 8 MVC** (Razor Views, TagHelpers, ViewComponents) & **ASP.NET Core Web API** |
| **Architecture & Patterns** | **Clean Architecture** (4 Layers), **Repository & Unit of Work**, **Specification Pattern**, **Declarative State Machines**, **Strategy / Adapter Pattern**, **Idempotency Middleware** |
| **Database & ORM** | **Entity Framework Core 8** (`8.0.11`), **Microsoft SQL Server** & **SQLite 3 (WAL Mode)**, 60 Fluent `IEntityTypeConfiguration<T>` classes, Code-First Migrations |
| **Real-Time Communication** | **ASP.NET Core SignalR** (`/hubs/app` WebSockets with automatic reconnect & React Query live invalidation) |
| **Security & Identity** | **JWT Bearer (HMAC-SHA256)**, Refresh Token Rotation, **PBKDF2-SHA256**, **Otp.NET (RFC 6238 TOTP 2FA)**, SMS/Email OTP, RBAC Policies, Scoped File Tokens |
| **Validation, Mapping & Logging** | **FluentValidation**, **AutoMapper**, **Serilog** (Structured Console & Rolling File Sinks), **Swashbuckle OpenAPI 3.0.1 / Swagger UI** |
| **Frontend Stack** | **React 18**, **Vite 6**, **Tailwind CSS**, **TanStack React Query v5**, **Lucide Icons**, Bilingual `i18n` (`ar-EG` RTL / `en-US` LTR) |
| **External Integrations** | **Stripe** (`@stripe/react-stripe-js`, Payment Intents, Hosted Checkout & HMAC-SHA256 Webhooks), **Google Maps / Places / Routes API** (with built-in offline Cairo fallback), **SMTP Email** (with built-in local OTP/Email Simulator Dock) |
| **Automated Testing** | **xUnit**, **FluentAssertions**, `Microsoft.AspNetCore.Mvc.Testing` (`WebApplicationFactory`), **Vitest**, **Playwright** |

---

## 5. Repository Folder Structure

```text
FixNGoFinal/
├── src/                                  # Backend & CLI Source Code (.NET 8 / C# 12)
│   ├── FixNGo.Domain/                    #   Enterprise Core: 60 Entities, Enums, Value Objects, State Machines
│   ├── FixNGo.Application/               #   Use Cases: 18 Services, Interfaces, DTOs, Validators, AutoMapper
│   ├── FixNGo.Infrastructure/            #   EF Core 8 AppDbContext, 60 Configurations, Migrations, Adapters
│   ├── FixNGo.Web/                       #   ASP.NET Core 8 MVC + REST API Controllers + SignalR Hub + Views
│   └── FixNGo.Cli/                       #   Database administration, seeding, and verified backup CLI
├── client/                               # Frontend Source Code (React 18 + Vite 6 + Tailwind CSS)
│   ├── public/                           #   Brand assets & icons
│   └── src/                              #   Landing page + 143 mobile/console screens across all 5 roles
├── tests/                                # Automated Test Suites (88 Unit & Integration Tests)
│   ├── FixNGo.Domain.Tests/              #   State machines, pricing, matching, Luhn/IBAN rules
│   ├── FixNGo.Application.Tests/         #   Clean Architecture dependency rules & service tests
│   └── FixNGo.Api.Tests/                 #   Full HTTP pipeline, RBAC matrix, Stripe, Cash handshake & MVC tests
├── database/                             # Database Deliverables
│   ├── erd/                              #   FixNGo_ERD.png, FixNGo_ERD.svg, FixNGo_ERD.pdf & Data Dictionary
│   ├── migrations/                       #   EF Core 8 InitialCreate Migration & Model Snapshot
│   └── scripts/                          #   SQL Server DDL, SQLite DDL & Reference Seed T-SQL Scripts
├── documentation/                        # Project Documentation (PDF)
│   └── FixNGo_Project_Documentation_SRS.pdf
├── api-documentation/                    # API Documentation, OpenAPI 3.0.1 JSON, RBAC Matrix & Postman Collection
├── presentation/                         # Graduation Presentation (PPTX)
│   └── FixNGo_Final_Presentation.pptx
├── tools/                                # Build, clone verification & guardrail PowerShell scripts
├── FixNGo.sln                            # Visual Studio / .NET CLI Solution
├── setup.bat                             # One-click first-time setup wizard
├── start.bat                             # One-click build & launch script
├── dummy-db.bat                          # One-click demo data seeder (200+ realistic accounts & workflows)
├── remove-db.bat                         # Verified backup + database reset
└── restore-db.bat                        # Restore latest database backup
```

---

## 6. Prerequisites & How to Run the Project

### 6.1 Prerequisites
- **[.NET 8.0 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)** (`8.0.x` or newer)
- **[Node.js 18+](https://nodejs.org/)** & `npm` (for compiling the React/Vite frontend bundle)
- **OS:** Windows 10/11 (PowerShell 5.1+ for `.bat` shortcuts) or Linux/macOS via `.NET CLI`
- **Database:** Runs **zero-config out of the box** on embedded **SQLite WAL** (no database server installation required), or connects to **Microsoft SQL Server** (`LocalDB` / `SQLEXPRESS` / full SQL Server).

---

### 6.2 Option A — Quick Start on Windows (Recommended · Zero Configuration)

1. **Clone the repository:**
   ```powershell
   git clone https://github.com/asserkhairallah2/FixNGoFinal.git
   cd FixNGoFinal
   ```
2. **Install frontend packages (first time only):**
   ```powershell
   npm --prefix client install
   ```
3. **Run initial setup & start the platform:**
   ```bat
   setup.bat
   start.bat
   ```
   *(Optional)* To populate **200+ realistic demo accounts, vehicles, verified mechanics, tow captains, service centers, bookings, and trips** for instant testing across all 5 roles:
   ```bat
   dummy-db.bat
   start.bat
   ```
   *(After running `dummy-db.bat`, generated demo credentials for every role are written to `dummy-db.md`.)*

---

### 6.3 Option B — Manual Build & Run via `.NET CLI` + `npm` (Cross-Platform)

```powershell
# 1. Build the React frontend bundle into src/FixNGo.Web/wwwroot
cd client
npm install
npm run build
cd ..

# 2. Build and run the ASP.NET Core 8 MVC + API + SignalR host
dotnet build FixNGo.sln -c Release
dotnet run --project src/FixNGo.Web -c Release --urls "http://localhost:5080"
```

### 6.4 Key Application URLs (Once Running)
- **Main Platform (Landing Page + Interactive Mobile App + Simulator Dock):** `http://localhost:5080/`
- **Interactive Swagger / OpenAPI UI:** `http://localhost:5080/swagger`
- **Server-Rendered MVC Service Centers Portal:** `http://localhost:5080/mvc/centers`
- **Clean Architecture Live Diagnostics Portal:** `http://localhost:5080/mvc/architecture`
- **Health Check Endpoint:** `http://localhost:5080/health`

---

### 6.5 Running with Microsoft SQL Server (Optional)
By default, FixNGo runs seamlessly on SQLite (`data/fixngo.db`). To switch to **SQL Server**:
1. Run [`database/scripts/01_FixNGo_Schema_SQLServer.sql`](./database/scripts/01_FixNGo_Schema_SQLServer.sql) and [`database/scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql`](./database/scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql) in SSMS (or run `dotnet ef database update --project src/FixNGo.Infrastructure --startup-project src/FixNGo.Web`).
2. Set the provider and connection string via environment variables (or `appsettings.Development.json`):
   ```powershell
   $env:Database__Provider = "SqlServer"
   $env:ConnectionStrings__DefaultConnection = "Server=(localdb)\MSSQLLocalDB;Database=FixNGoDb;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True"
   dotnet run --project src/FixNGo.Web
   ```

---

### 6.6 Running Automated Tests (88 Unit, Architecture & API Integration Tests)

```powershell
# Frontend unit & screen-registry tests (Vitest)
npm --prefix client test

# Backend Domain, Clean Architecture & Full API/MVC Integration tests (xUnit)
dotnet test FixNGo.sln -c Release
```

---

## 7. Team Members & Supervision

**DEPI — Digital Egypt Pioneers Initiative (.NET Full Stack Track)**

- **Asser Khairallah**
- **Haneen Alaa**
- **Doaa Mohamed**
- **Youssef Sherif**
- **Mohamed Ayman**
- **Shaaban Sayed**

**Supervised by:** *Eng. Abdelrahman Shaaban*
