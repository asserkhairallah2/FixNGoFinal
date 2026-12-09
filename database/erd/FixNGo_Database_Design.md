# FixNGo — Database Design, ERD & Complete Data Dictionary

> **DEPI (.NET Full Stack Track) Graduation Project**  
> **ORM & Engines:** Entity Framework Core 8 (`AppDbContext` + 60 `IEntityTypeConfiguration<T>` classes) supporting **Microsoft SQL Server** and **SQLite 3 (WAL)**.

---

## 1. Visual Entity Relationship Diagram (ERD)

![FixNGo Entity Relationship Diagram](./FixNGo_ERD.png)

- **High-Resolution PNG:** [`FixNGo_ERD.png`](./FixNGo_ERD.png)
- **Scalable Vector SVG:** [`FixNGo_ERD.svg`](./FixNGo_ERD.svg)
- **Printable PDF:** [`FixNGo_ERD.pdf`](./FixNGo_ERD.pdf)

---

## 2. Core Relational Model (Mermaid `erDiagram`)

```mermaid
erDiagram
    Users ||--o{ Sessions : owns
    Users ||--o{ Vehicles : owns
    Users ||--o| ProviderProfiles : has_profile
    Users ||--o{ KycApplications : submits
    KycApplications ||--o{ KycDocuments : attaches
    Users ||--o{ ServiceRequests : requests_as_customer
    Users ||--o{ ServiceRequests : assigned_as_provider
    Vehicles ||--o{ ServiceRequests : for_vehicle
    ServiceTypes ||--o{ ServiceRequests : categorizes
    ServiceTypes ||--o{ FollowUpQuestions : asks
    ServiceRequests ||--o{ RequestEvents : logs_timeline
    ServiceRequests ||--o{ Offers : dispatches
    Users ||--o{ Offers : receives_offer
    ServiceRequests ||--o{ Quotes : estimates
    Quotes ||--o{ QuoteLines : itemizes
    ServiceRequests ||--o{ Disputes : raises
    Users ||--o{ ServiceCenters : manages_center
    ServiceCenters ||--o{ CenterServices : offers_service
    ServiceCenters ||--o{ WorkingHours : schedules
    ServiceCenters ||--o{ Bays : operates_bay
    ServiceCenters ||--o{ Technicians : employs
    ServiceCenters ||--o{ Bookings : accepts_booking
    CenterServices ||--o{ Bookings : books_service
    Bookings ||--o| WorkOrders : generates_work_order
    ServiceRequests ||--o| Invoices : bills_request
    Bookings ||--o| Invoices : bills_booking
    Users ||--o{ Invoices : billed_to
    Users ||--o{ Payments : pays
    Payments ||--o| PaymentReviews : reconciled_by
    Users ||--o| Wallets : holds_wallet
    Wallets ||--o{ WalletEntries : records_ledger
    Users ||--o{ BankAccounts : registers_iban
    BankAccounts ||--o{ Withdrawals : receives_payout
    ServiceRequests ||--o{ ChatThreads : opens_chat
    Bookings ||--o{ ChatThreads : opens_booking_chat
    ChatThreads ||--o{ ChatMessages : contains
    Users ||--o{ Reviews : writes_or_receives
    Users ||--o{ Notifications : notified
    Users ||--o{ SupportTickets : opens_ticket
    SupportTickets ||--o{ SupportMessages : replies
    Users ||--o{ EmergencyEvents : triggers_sos
    Users ||--o{ SafetyReports : reports_incident
```

---

## 3. Architectural & Schema Conventions

1. **Primary Keys & Audit Timestamps:** All 60 Domain entities inherit from `BaseEntity` (`Id` as `uniqueidentifier` / `Guid`, and `CreatedAt` in UTC).
2. **Monetary Precision (Zero Floating-Point Drift):** All currency values (`EstimateMinor`, `QuoteMinor`, `SubtotalMinor`, `ServiceFeeMinor`, `TotalMinor`, `AmountMinor`) are stored as 64-bit integers (`bigint`) in **EGP minor units (piasters, 1 EGP = 100 minor)**.
3. **Optimistic Concurrency Control:** High-contention aggregates (`Users`, `ServiceRequests`, `Offers`, `Bookings`, `Wallets`) carry concurrency tokens (`RowVersion`) preventing double-acceptance and race conditions.
4. **Append-Only Financial Ledger:** Provider balances are derived from immutable `WalletEntries` (`JobEarning`, `Withdrawal`, `Refund`, `Adjustment`) linked to `Wallets`.
5. **Declarative Finite-State Machines:** `ServiceRequests`, `Bookings`, `WorkOrders`, `Withdrawals`, and `KycApplications` enforce strict domain transitions in `FixNGo.Domain.StateMachines`.

---

## 4. Complete Relational Data Dictionary (61 Physical Tables)

### 1. Identity, Authentication & Security

#### Table `[Users]` *(Entity: `User`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AreaLabel` | `nvarchar(max)` | YES | — |
| `AvatarFileId` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `DeletionRequestedAt` | `datetime2` | YES | — |
| `Email` | `nvarchar(254)` | NO | — |
| `EmailVerified` | `bit` | NO | — |
| `FullName` | `nvarchar(120)` | NO | — |
| `IsSuperAdmin` | `bit` | NO | — |
| `KycStatus` | `nvarchar(max)` | NO | — |
| `Language` | `nvarchar(max)` | NO | — |
| `LastActiveAt` | `datetime2` | YES | — |
| `Latitude` | `float` | YES | — |
| `Longitude` | `float` | YES | — |
| `OtpOnLogin` | `bit` | NO | — |
| `PasswordHash` | `nvarchar(256)` | NO | — |
| `PendingTotpSecret` | `nvarchar(max)` | YES | — |
| `Phone` | `nvarchar(450)` | YES | — |
| `PhoneVerified` | `bit` | NO | — |
| `Role` | `nvarchar(max)` | NO | — |
| `RowVersion` | `rowversion` | NO | — |
| `SmsTwoFactorEnabled` | `bit` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `Theme` | `nvarchar(max)` | NO | — |
| `TotpEnabled` | `bit` | NO | — |
| `TwoFactorEnabled` | `bit` | NO | — |
| `TwoFactorRecoveryHashes` | `nvarchar(max)` | YES | — |
| `TwoFactorSecret` | `nvarchar(max)` | YES | — |

- **Indexes:** `IX_Users_Email` (UNIQUE: Email), `IX_Users_Phone` (UNIQUE: Phone)

#### Table `[Sessions]` *(Entity: `Session`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CityLabel` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `DeviceLabel` | `nvarchar(max)` | YES | — |
| `ExpiresAt` | `datetime2` | NO | — |
| `IpAddress` | `nvarchar(max)` | YES | — |
| `IsCurrent` | `bit` | NO | — |
| `RefreshTokenHash` | `nvarchar(128)` | NO | — |
| `RevokedAt` | `datetime2` | YES | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_Sessions_RefreshTokenHash` (RefreshTokenHash), `IX_Sessions_UserId` (UserId)

#### Table `[OtpCodes]` *(Entity: `OtpCode`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Attempts` | `int` | NO | — |
| `CodeHash` | `nvarchar(max)` | NO | — |
| `Consumed` | `bit` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `ExpiresAt` | `datetime2` | NO | — |
| `Purpose` | `nvarchar(450)` | NO | — |
| `ResendCount` | `int` | NO | — |
| `Target` | `nvarchar(450)` | NO | — |

- **Indexes:** `IX_OtpCodes_Target_Purpose_CreatedAt` (Target, Purpose, CreatedAt)

#### Table `[PasswordResetTokens]` *(Entity: `PasswordResetToken`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Consumed` | `bit` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `ExpiresAt` | `datetime2` | NO | — |
| `Purpose` | `nvarchar(max)` | NO | — |
| `TokenHash` | `nvarchar(450)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_PasswordResetTokens_TokenHash` (TokenHash), `IX_PasswordResetTokens_UserId` (UserId)

#### Table `[DeviceTokens]` *(Entity: `DeviceToken`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Active` | `bit` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Platform` | `nvarchar(max)` | NO | — |
| `Token` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_DeviceTokens_UserId` (UserId)

#### Table `[AccountDeletionRequests]` *(Entity: `AccountDeletionRequest`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Anonymised` | `bit` | NO | — |
| `BlockersJson` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `ScheduledAt` | `datetime2` | YES | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_AccountDeletionRequests_UserId` (UserId)

### 2. Providers & KYC Verification

#### Table `[ProviderProfiles]` *(Entity: `ProviderProfile`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CompletedJobs` | `int` | NO | — |
| `CoverageArea` | `nvarchar(max)` | YES | — |
| `CoverageRadiusKm` | `float` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `ExpertiseJson` | `nvarchar(max)` | NO | — |
| `IsOnline` | `bit` | NO | — |
| `LastHeartbeatAt` | `datetime2` | YES | — |
| `Latitude` | `float` | YES | — |
| `Longitude` | `float` | YES | — |
| `Rating` | `decimal(18,2)` | NO | — |
| `RatingCount` | `int` | NO | — |
| `TruckCapacityTonnes` | `decimal(18,2)` | YES | — |
| `TruckMake` | `nvarchar(max)` | YES | — |
| `TruckPhotoFileId` | `nvarchar(max)` | YES | — |
| `TruckPlate` | `nvarchar(max)` | YES | — |
| `TruckType` | `nvarchar(max)` | YES | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `YearsExperience` | `int` | NO | — |

- **Indexes:** `IX_ProviderProfiles_UserId` (UNIQUE: UserId)

#### Table `[KycApplications]` *(Entity: `KycApplication`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Address` | `nvarchar(max)` | YES | — |
| `ApplicantType` | `nvarchar(max)` | NO | — |
| `BusinessName` | `nvarchar(max)` | YES | — |
| `Code` | `nvarchar(450)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Latitude` | `float` | YES | — |
| `Longitude` | `float` | YES | — |
| `ReviewedAt` | `datetime2` | YES | — |
| `ReviewedBy` | `uniqueidentifier` | YES | — |
| `ReviewerNote` | `nvarchar(max)` | YES | — |
| `ServicesJson` | `nvarchar(max)` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_KycApplications_Code` (UNIQUE: Code), `IX_KycApplications_UserId` (UserId)

#### Table `[KycDocuments]` *(Entity: `KycDocument`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `ApplicationId` | `uniqueidentifier` | NO | **FK** → `KycApplications` |
| `CreatedAt` | `datetime2` | NO | — |
| `DocumentType` | `nvarchar(max)` | NO | — |
| `FileId` | `uniqueidentifier` | NO | **FK** → `UploadedFiles` |
| `ReviewNote` | `nvarchar(max)` | YES | — |
| `ReviewedAt` | `datetime2` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_KycDocuments_ApplicationId` (ApplicationId), `IX_KycDocuments_FileId` (FileId)

### 3. Vehicles, Lookups & Roadside Dispatch

#### Table `[Vehicles]` *(Entity: `Vehicle`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Color` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Fuel` | `nvarchar(max)` | NO | — |
| `IsPrimary` | `bit` | NO | — |
| `Make` | `nvarchar(max)` | NO | — |
| `Model` | `nvarchar(max)` | NO | — |
| `OwnerId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `PhotoFileId` | `nvarchar(max)` | YES | — |
| `Plate` | `nvarchar(20)` | NO | — |
| `Year` | `int` | NO | — |

- **Indexes:** `IX_Vehicles_OwnerId_Plate` (UNIQUE: OwnerId, Plate)

#### Table `[VehicleMakes]` *(Entity: `VehicleMake`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Name` | `nvarchar(450)` | NO | — |

- **Indexes:** `IX_VehicleMakes_Name` (UNIQUE: Name)

#### Table `[VehicleModels]` *(Entity: `VehicleModel`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `MakeId` | `uniqueidentifier` | NO | **FK** → `VehicleMakes` |
| `Name` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_VehicleModels_MakeId` (MakeId)

#### Table `[ServiceTypes]` *(Entity: `ServiceType`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Key` | `nvarchar(450)` | NO | — |
| `Kind` | `nvarchar(max)` | NO | — |
| `NameAr` | `nvarchar(max)` | NO | — |
| `NameEn` | `nvarchar(max)` | NO | — |
| `SortOrder` | `int` | NO | — |

- **Indexes:** `IX_ServiceTypes_Key` (UNIQUE: Key)

#### Table `[FollowUpQuestions]` *(Entity: `FollowUpQuestion`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AnswerType` | `nvarchar(max)` | NO | — |
| `ChoicesJson` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `EscalatesToP0WhenYes` | `bit` | NO | — |
| `Key` | `nvarchar(max)` | NO | — |
| `QuestionAr` | `nvarchar(max)` | NO | — |
| `QuestionEn` | `nvarchar(max)` | NO | — |
| `ServiceTypeId` | `uniqueidentifier` | NO | **FK** → `ServiceTypes` |
| `SortOrder` | `int` | NO | — |

- **Indexes:** `IX_FollowUpQuestions_ServiceTypeId` (ServiceTypeId)

#### Table `[ProblemTypes]` *(Entity: `ProblemType`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Key` | `nvarchar(450)` | NO | — |
| `NameAr` | `nvarchar(max)` | NO | — |
| `NameEn` | `nvarchar(max)` | NO | — |
| `RecommendedServiceKey` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_ProblemTypes_Key` (UNIQUE: Key)

#### Table `[ServiceRequests]` *(Entity: `ServiceRequest`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AcceptedAt` | `datetime2` | YES | — |
| `AnswersJson` | `nvarchar(max)` | YES | — |
| `AssignedProviderId` | `uniqueidentifier` | YES | **FK** → `Users` |
| `CancellationReason` | `nvarchar(max)` | YES | — |
| `Code` | `nvarchar(450)` | NO | — |
| `CompletedAt` | `datetime2` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerCashConfirmed` | `bit` | NO | — |
| `CustomerConfirmDeadlineAt` | `datetime2` | YES | — |
| `CustomerId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `CustomerRejectionCount` | `int` | NO | — |
| `DestinationAddress` | `nvarchar(max)` | YES | — |
| `DestinationLatitude` | `float` | YES | — |
| `DestinationLongitude` | `float` | YES | — |
| `DistanceKm` | `float` | NO | — |
| `EstimateMinor` | `bigint` | YES | — |
| `Kind` | `nvarchar(max)` | NO | — |
| `Note` | `nvarchar(max)` | YES | — |
| `PaymentMethod` | `nvarchar(max)` | YES | — |
| `PendingOfferId` | `uniqueidentifier` | YES | — |
| `PendingProviderId` | `uniqueidentifier` | YES | — |
| `PickupAddress` | `nvarchar(max)` | NO | — |
| `PickupLatitude` | `float` | NO | — |
| `PickupLongitude` | `float` | NO | — |
| `Priority` | `nvarchar(max)` | NO | — |
| `Problem` | `nvarchar(max)` | YES | — |
| `QuoteMinor` | `bigint` | YES | — |
| `RadiusKm` | `float` | NO | — |
| `RowVersion` | `rowversion` | NO | — |
| `SearchExpiresAt` | `datetime2` | YES | — |
| `ServiceTypeId` | `uniqueidentifier` | YES | — |
| `SettingsVersion` | `int` | NO | — |
| `Status` | `nvarchar(450)` | NO | — |
| `VehicleId` | `uniqueidentifier` | YES | **FK** → `Vehicles` |

- **Indexes:** `IX_ServiceRequests_AssignedProviderId` (AssignedProviderId), `IX_ServiceRequests_Code` (UNIQUE: Code), `IX_ServiceRequests_CustomerId` (CustomerId), `IX_ServiceRequests_VehicleId` (VehicleId), `IX_ServiceRequests_Status_CreatedAt` (Status, CreatedAt)

#### Table `[RequestEvents]` *(Entity: `RequestEvent`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `ActorId` | `uniqueidentifier` | YES | — |
| `At` | `datetime2` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Note` | `nvarchar(max)` | YES | — |
| `RequestId` | `uniqueidentifier` | NO | **FK** → `ServiceRequests` |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_RequestEvents_RequestId` (RequestId)

#### Table `[RequestPhotos]` *(Entity: `RequestPhoto`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `FileId` | `uniqueidentifier` | NO | **FK** → `UploadedFiles` |
| `RequestId` | `uniqueidentifier` | NO | **FK** → `ServiceRequests` |

- **Indexes:** `IX_RequestPhotos_FileId` (FileId), `IX_RequestPhotos_RequestId` (RequestId)

#### Table `[Offers]` *(Entity: `Offer`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerSelected` | `bit` | NO | — |
| `DeclineReason` | `nvarchar(max)` | YES | — |
| `DistanceKm` | `float` | NO | — |
| `EtaMinutes` | `int` | NO | — |
| `ExpiresAt` | `datetime2` | NO | — |
| `IsP0` | `bit` | NO | — |
| `PriceMinor` | `bigint` | NO | — |
| `ProviderId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `RequestId` | `uniqueidentifier` | NO | **FK** → `ServiceRequests` |
| `RowVersion` | `rowversion` | NO | — |
| `Score` | `float` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_Offers_ProviderId` (ProviderId), `IX_Offers_RequestId_ProviderId` (UNIQUE: RequestId, ProviderId)

#### Table `[Quotes]` *(Entity: `Quote`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CalloutMinor` | `bigint` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CreatedBy` | `uniqueidentifier` | YES | — |
| `Diagnosis` | `nvarchar(max)` | YES | — |
| `LaborMinor` | `bigint` | NO | — |
| `PartsMinor` | `bigint` | NO | — |
| `ProviderNetMinor` | `bigint` | NO | — |
| `RequestId` | `uniqueidentifier` | NO | **FK** → `ServiceRequests` |
| `ServiceFeeMinor` | `bigint` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `TotalMinor` | `bigint` | NO | — |
| `Version` | `int` | NO | — |

- **Indexes:** `IX_Quotes_RequestId_Version` (UNIQUE: RequestId, Version)

#### Table `[QuoteLines]` *(Entity: `QuoteLine`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Name` | `nvarchar(max)` | NO | — |
| `Quantity` | `int` | NO | — |
| `QuoteId` | `uniqueidentifier` | NO | **FK** → `Quotes` |
| `UnitPriceMinor` | `bigint` | NO | — |

- **Indexes:** `IX_QuoteLines_QuoteId` (QuoteId)

#### Table `[Disputes]` *(Entity: `Dispute`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `ProposedResolution` | `nvarchar(max)` | YES | — |
| `Reason` | `nvarchar(max)` | NO | — |
| `RequestId` | `uniqueidentifier` | NO | **FK** → `ServiceRequests` |
| `Resolved` | `bit` | NO | — |

- **Indexes:** `IX_Disputes_RequestId` (RequestId)

#### Table `[CancellationReasons]` *(Entity: `CancellationReason`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Key` | `nvarchar(450)` | NO | — |
| `LabelAr` | `nvarchar(max)` | NO | — |
| `LabelEn` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_CancellationReasons_Key` (UNIQUE: Key)

#### Table `[RejectReasons]` *(Entity: `RejectReason`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Key` | `nvarchar(450)` | NO | — |
| `LabelAr` | `nvarchar(max)` | NO | — |
| `LabelEn` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_RejectReasons_Key` (UNIQUE: Key)

#### Table `[ChecklistTemplates]` *(Entity: `ChecklistTemplate`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `ItemAr` | `nvarchar(max)` | NO | — |
| `ItemEn` | `nvarchar(max)` | NO | — |
| `Key` | `nvarchar(max)` | NO | — |
| `SortOrder` | `int` | NO | — |
| `Workflow` | `nvarchar(max)` | NO | — |

### 4. Service Centers, Bookings & Work Orders

#### Table `[ServiceCenters]` *(Entity: `ServiceCenter`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Address` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Description` | `nvarchar(max)` | YES | — |
| `Latitude` | `float` | YES | — |
| `LogoFileId` | `nvarchar(max)` | YES | — |
| `Longitude` | `float` | YES | — |
| `Name` | `nvarchar(160)` | NO | — |
| `OwnerId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `Phone` | `nvarchar(max)` | NO | — |
| `PhotoFileId` | `nvarchar(max)` | YES | — |
| `Rating` | `decimal(18,2)` | NO | — |
| `RatingCount` | `int` | NO | — |
| `RecommendPercent` | `int` | NO | — |

- **Indexes:** `IX_ServiceCenters_OwnerId` (OwnerId)

#### Table `[CenterServices]` *(Entity: `CenterService`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `CreatedAt` | `datetime2` | NO | — |
| `Description` | `nvarchar(max)` | YES | — |
| `DurationMinutes` | `int` | NO | — |
| `IsActive` | `bit` | NO | — |
| `Name` | `nvarchar(max)` | NO | — |
| `PriceMinor` | `bigint` | NO | — |

- **Indexes:** `IX_CenterServices_CenterId` (CenterId)

#### Table `[WorkingHours]` *(Entity: `WorkingHours`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `CloseTime` | `time` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `DayOfWeek` | `int` | NO | — |
| `IsClosed` | `bit` | NO | — |
| `IsSpecial` | `bit` | NO | — |
| `OpenTime` | `time` | NO | — |

- **Indexes:** `IX_WorkingHours_CenterId` (CenterId)

#### Table `[Bays]` *(Entity: `Bay`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `CreatedAt` | `datetime2` | NO | — |
| `IsActive` | `bit` | NO | — |
| `Name` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_Bays_CenterId` (CenterId)

#### Table `[Technicians]` *(Entity: `Technician`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `CreatedAt` | `datetime2` | NO | — |
| `IsActive` | `bit` | NO | — |
| `Name` | `nvarchar(max)` | NO | — |
| `Phone` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_Technicians_CenterId` (CenterId)

#### Table `[Bookings]` *(Entity: `Booking`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CancelReason` | `nvarchar(max)` | YES | — |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `CheckedInAt` | `datetime2` | YES | — |
| `Code` | `nvarchar(450)` | NO | — |
| `CompletedAt` | `datetime2` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `Note` | `nvarchar(max)` | YES | — |
| `PriceMinor` | `bigint` | NO | — |
| `RejectReason` | `nvarchar(max)` | YES | — |
| `RowVersion` | `rowversion` | NO | — |
| `ServiceId` | `uniqueidentifier` | NO | **FK** → `CenterServices` |
| `SlotEnd` | `datetime2` | NO | — |
| `SlotStart` | `datetime2` | NO | — |
| `StartedAt` | `datetime2` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |
| `VehicleId` | `uniqueidentifier` | YES | **FK** → `Vehicles` |

- **Indexes:** `IX_Bookings_CenterId` (CenterId), `IX_Bookings_Code` (UNIQUE: Code), `IX_Bookings_CustomerId` (CustomerId), `IX_Bookings_ServiceId` (ServiceId), `IX_Bookings_VehicleId` (VehicleId)

#### Table `[WorkOrders]` *(Entity: `WorkOrder`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `BayId` | `uniqueidentifier` | YES | **FK** → `Bays` |
| `BookingId` | `uniqueidentifier` | NO | **FK** → `Bookings` |
| `CenterId` | `uniqueidentifier` | NO | **FK** → `ServiceCenters` |
| `ChecklistJson` | `nvarchar(max)` | YES | — |
| `Code` | `nvarchar(450)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Notes` | `nvarchar(max)` | YES | — |
| `ReadyAt` | `datetime2` | YES | — |
| `StartedAt` | `datetime2` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |
| `SupervisorReviewed` | `bit` | NO | — |
| `TechnicianId` | `uniqueidentifier` | YES | **FK** → `Technicians` |

- **Indexes:** `IX_WorkOrders_BayId` (BayId), `IX_WorkOrders_BookingId` (BookingId), `IX_WorkOrders_CenterId` (CenterId), `IX_WorkOrders_Code` (UNIQUE: Code), `IX_WorkOrders_TechnicianId` (TechnicianId)

### 5. Payments, Stripe, Invoices & Provider Wallets

#### Table `[Invoices]` *(Entity: `Invoice`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `BookingId` | `uniqueidentifier` | YES | **FK** → `Bookings` |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerCashConfirmed` | `bit` | NO | — |
| `CustomerId` | `uniqueidentifier` | NO | — |
| `IssuedAt` | `datetime2` | NO | — |
| `LinesJson` | `nvarchar(max)` | YES | — |
| `Method` | `nvarchar(max)` | YES | — |
| `Number` | `nvarchar(450)` | NO | — |
| `RequestId` | `uniqueidentifier` | YES | **FK** → `ServiceRequests` |
| `ServiceFeeMinor` | `bigint` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `SubtotalMinor` | `bigint` | NO | — |
| `TotalMinor` | `bigint` | NO | — |

- **Indexes:** `IX_Invoices_BookingId` (BookingId), `IX_Invoices_Number` (UNIQUE: Number), `IX_Invoices_RequestId` (RequestId)

#### Table `[Payments]` *(Entity: `Payment`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AmountMinor` | `bigint` | NO | — |
| `BookingId` | `uniqueidentifier` | YES | **FK** → `Bookings` |
| `CreatedAt` | `datetime2` | NO | — |
| `FailureReason` | `nvarchar(max)` | YES | — |
| `GatewayTransactionId` | `nvarchar(max)` | YES | — |
| `IdempotencyKey` | `nvarchar(450)` | YES | — |
| `Method` | `nvarchar(max)` | NO | — |
| `MethodReference` | `nvarchar(max)` | YES | — |
| `PayerId` | `uniqueidentifier` | NO | — |
| `RequestId` | `uniqueidentifier` | YES | **FK** → `ServiceRequests` |
| `SettledAt` | `datetime2` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_Payments_BookingId` (BookingId), `IX_Payments_IdempotencyKey` (UNIQUE: IdempotencyKey), `IX_Payments_RequestId` (RequestId)

#### Table `[PaymentMethods]` *(Entity: `PaymentMethod`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Brand` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `ExpMonth` | `int` | YES | — |
| `ExpYear` | `int` | YES | — |
| `IsDefault` | `bit` | NO | — |
| `Label` | `nvarchar(max)` | YES | — |
| `Last4` | `nvarchar(max)` | YES | — |
| `Token` | `nvarchar(max)` | YES | — |
| `Type` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_PaymentMethods_UserId` (UserId)

#### Table `[PaymentReviews]` *(Entity: `PaymentReview`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AdjustedMinor` | `bigint` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerConfirmedMinor` | `bigint` | NO | — |
| `DisputeId` | `uniqueidentifier` | YES | **FK** → `Disputes` |
| `Note` | `nvarchar(max)` | YES | — |
| `PaymentId` | `uniqueidentifier` | YES | **FK** → `Payments` |
| `ProviderCollectedMinor` | `bigint` | NO | — |
| `RecordedMinor` | `bigint` | NO | — |
| `RequestId` | `uniqueidentifier` | NO | — |
| `ReviewedAt` | `datetime2` | YES | — |
| `ReviewedBy` | `uniqueidentifier` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_PaymentReviews_DisputeId` (DisputeId), `IX_PaymentReviews_PaymentId` (PaymentId)

#### Table `[Wallets]` *(Entity: `Wallet`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `RowVersion` | `rowversion` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_Wallets_UserId` (UNIQUE: UserId)

#### Table `[WalletEntries]` *(Entity: `WalletEntry`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AmountMinor` | `bigint` | NO | — |
| `At` | `datetime2` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Reference` | `nvarchar(max)` | NO | — |
| `Type` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | YES | **FK** → `Users` |
| `WalletId` | `uniqueidentifier` | NO | **FK** → `Wallets` |

- **Indexes:** `IX_WalletEntries_UserId` (UserId), `IX_WalletEntries_WalletId` (WalletId)

#### Table `[Banks]` *(Entity: `Bank`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Code` | `nvarchar(450)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `NameAr` | `nvarchar(max)` | NO | — |
| `NameEn` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_Banks_Code` (UNIQUE: Code)

#### Table `[BankAccounts]` *(Entity: `BankAccount`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `BankName` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `HolderName` | `nvarchar(max)` | NO | — |
| `IbanEncrypted` | `nvarchar(max)` | YES | — |
| `IbanLast4` | `nvarchar(max)` | NO | — |
| `IsDefault` | `bit` | NO | — |
| `IsVerified` | `bit` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_BankAccounts_UserId` (UserId)

#### Table `[Withdrawals]` *(Entity: `Withdrawal`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AmountMinor` | `bigint` | NO | — |
| `BankAccountId` | `uniqueidentifier` | NO | **FK** → `BankAccounts` |
| `Code` | `nvarchar(450)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `FailureReason` | `nvarchar(max)` | YES | — |
| `FeeMinor` | `bigint` | NO | — |
| `IdempotencyKey` | `nvarchar(450)` | YES | — |
| `NetMinor` | `bigint` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_Withdrawals_BankAccountId` (BankAccountId), `IX_Withdrawals_Code` (UNIQUE: Code), `IX_Withdrawals_IdempotencyKey` (UNIQUE: IdempotencyKey), `IX_Withdrawals_UserId` (UserId)

#### Table `[WithdrawalEvents]` *(Entity: `WithdrawalEvent`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `At` | `datetime2` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |
| `WithdrawalId` | `uniqueidentifier` | NO | **FK** → `Withdrawals` |

- **Indexes:** `IX_WithdrawalEvents_WithdrawalId` (WithdrawalId)

### 6. Real-Time Chat, Reviews, Support, Safety & Governance

#### Table `[ChatThreads]` *(Entity: `ChatThread`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `BookingId` | `uniqueidentifier` | YES | **FK** → `Bookings` |
| `CounterpartId` | `uniqueidentifier` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerId` | `uniqueidentifier` | NO | — |
| `IsReadOnly` | `bit` | NO | — |
| `RequestId` | `uniqueidentifier` | YES | **FK** → `ServiceRequests` |

- **Indexes:** `IX_ChatThreads_BookingId` (BookingId), `IX_ChatThreads_RequestId` (RequestId)

#### Table `[ChatMessages]` *(Entity: `ChatMessage`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `FileId` | `uniqueidentifier` | YES | — |
| `Latitude` | `float` | YES | — |
| `Longitude` | `float` | YES | — |
| `MessageType` | `nvarchar(max)` | NO | — |
| `ReadAt` | `datetime2` | YES | — |
| `SenderId` | `uniqueidentifier` | NO | — |
| `SentAt` | `datetime2` | NO | — |
| `Text` | `nvarchar(max)` | YES | — |
| `ThreadId` | `uniqueidentifier` | NO | **FK** → `ChatThreads` |

- **Indexes:** `IX_ChatMessages_ThreadId` (ThreadId)

#### Table `[Reviews]` *(Entity: `Review`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AuthorId` | `uniqueidentifier` | NO | — |
| `BookingId` | `uniqueidentifier` | YES | — |
| `CenterId` | `uniqueidentifier` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `CustomerId` | `uniqueidentifier` | YES | — |
| `IsHidden` | `bit` | NO | — |
| `IsReported` | `bit` | NO | — |
| `ProviderId` | `uniqueidentifier` | YES | — |
| `Recommend` | `bit` | NO | — |
| `RequestId` | `uniqueidentifier` | YES | — |
| `Stars` | `int` | NO | — |
| `TargetType` | `nvarchar(max)` | NO | — |
| `Text` | `nvarchar(max)` | YES | — |

- **Indexes:** `IX_Reviews_RequestId_AuthorId` (UNIQUE: RequestId, AuthorId)

#### Table `[Notifications]` *(Entity: `Notification`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Body` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `DeepLink` | `nvarchar(max)` | YES | — |
| `IsRead` | `bit` | NO | — |
| `ReadAt` | `datetime2` | YES | — |
| `Title` | `nvarchar(max)` | NO | — |
| `Type` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_Notifications_UserId` (UserId)

#### Table `[NotificationPreferences]` *(Entity: `NotificationPreference`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Bookings` | `bit` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Email` | `bit` | NO | — |
| `Offers` | `bit` | NO | — |
| `Push` | `bit` | NO | — |
| `TripsAndSafety` | `bit` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_NotificationPreferences_UserId` (UNIQUE: UserId)

#### Table `[SupportTickets]` *(Entity: `SupportTicket`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Amount` | `decimal(18,2)` | YES | — |
| `Category` | `nvarchar(max)` | NO | — |
| `Code` | `nvarchar(450)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Description` | `nvarchar(max)` | NO | — |
| `ReferenceId` | `uniqueidentifier` | YES | — |
| `ReferenceType` | `nvarchar(max)` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |
| `Subject` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_SupportTickets_Code` (UNIQUE: Code), `IX_SupportTickets_UserId` (UserId)

#### Table `[SupportMessages]` *(Entity: `SupportMessage`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AuthorName` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `FileId` | `uniqueidentifier` | YES | — |
| `FromSupport` | `bit` | NO | — |
| `Text` | `nvarchar(max)` | NO | — |
| `TicketId` | `uniqueidentifier` | NO | **FK** → `SupportTickets` |

- **Indexes:** `IX_SupportMessages_TicketId` (TicketId)

#### Table `[EmergencyEvents]` *(Entity: `EmergencyEvent`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `Latitude` | `float` | NO | — |
| `Longitude` | `float` | NO | — |
| `Note` | `nvarchar(max)` | YES | — |
| `RequestId` | `uniqueidentifier` | YES | — |
| `Resolved` | `bit` | NO | — |
| `UserId` | `uniqueidentifier` | NO | **FK** → `Users` |

- **Indexes:** `IX_EmergencyEvents_UserId` (UserId)

#### Table `[SafetyReports]` *(Entity: `SafetyReport`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Category` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Description` | `nvarchar(max)` | NO | — |
| `ReportedUserId` | `uniqueidentifier` | YES | **FK** → `Users` |
| `ReporterId` | `uniqueidentifier` | NO | **FK** → `Users` |
| `RequestId` | `uniqueidentifier` | YES | — |
| `ReviewNote` | `nvarchar(max)` | YES | — |
| `Status` | `nvarchar(max)` | NO | — |

- **Indexes:** `IX_SafetyReports_ReportedUserId` (ReportedUserId), `IX_SafetyReports_ReporterId` (ReporterId)

#### Table `[UploadedFiles]` *(Entity: `UploadedFile`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `ContentType` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `FileName` | `nvarchar(max)` | NO | — |
| `OwnerId` | `uniqueidentifier` | YES | — |
| `Purpose` | `nvarchar(max)` | NO | — |
| `SizeBytes` | `bigint` | NO | — |
| `StoredName` | `nvarchar(450)` | NO | — |

- **Indexes:** `IX_UploadedFiles_StoredName` (UNIQUE: StoredName)

#### Table `[AuditLogs]` *(Entity: `AuditLog`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Action` | `nvarchar(max)` | NO | — |
| `ActorId` | `uniqueidentifier` | NO | — |
| `AfterJson` | `nvarchar(max)` | YES | — |
| `BeforeJson` | `nvarchar(max)` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `EntityId` | `nvarchar(max)` | YES | — |
| `EntityType` | `nvarchar(max)` | NO | — |
| `Note` | `nvarchar(max)` | YES | — |
| `Reason` | `nvarchar(max)` | YES | — |

#### Table `[PlatformSettingsVersions]` *(Entity: `PlatformSettingsVersion`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `ChangedBy` | `uniqueidentifier` | YES | — |
| `CreatedAt` | `datetime2` | NO | — |
| `EffectiveAt` | `datetime2` | NO | — |
| `IsCurrent` | `bit` | NO | — |
| `SettingsJson` | `nvarchar(max)` | NO | — |
| `Version` | `int` | NO | — |

- **Indexes:** `IX_PlatformSettingsVersions_Version` (UNIQUE: Version)

#### Table `[Faqs]` *(Entity: `Faq`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AnswerAr` | `nvarchar(max)` | NO | — |
| `AnswerEn` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `QuestionAr` | `nvarchar(max)` | NO | — |
| `QuestionEn` | `nvarchar(max)` | NO | — |
| `SortOrder` | `int` | NO | — |

#### Table `[LegalDocuments]` *(Entity: `LegalDocument`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `BodyAr` | `nvarchar(max)` | NO | — |
| `BodyEn` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `Key` | `nvarchar(450)` | NO | — |
| `TitleAr` | `nvarchar(max)` | NO | — |
| `TitleEn` | `nvarchar(max)` | NO | — |
| `UpdatedAt` | `datetime2` | NO | — |
| `Version` | `int` | NO | — |

- **Indexes:** `IX_LegalDocuments_Key_Version` (UNIQUE: Key, Version)

#### Table `[Sequences]` *(Entity: `Sequence`)*

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `CreatedAt` | `datetime2` | NO | — |
| `NextValue` | `bigint` | NO | — |
| `Prefix` | `nvarchar(450)` | NO | — |

- **Indexes:** `IX_Sequences_Prefix` (UNIQUE: Prefix)

### 7. Implicit Many-to-Many Join Tables

#### Table `[SafetyReportAttachments]`

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `AttachmentsId` | `uniqueidentifier` | NO | **PK**, **FK** → `UploadedFiles` |
| `SafetyReportId` | `uniqueidentifier` | NO | **PK**, **FK** → `SafetyReports` |

#### Table `[SimMessages]`

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Body` | `nvarchar(max)` | NO | — |
| `Channel` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `IsRead` | `bit` | NO | — |
| `OtpCode` | `nvarchar(max)` | YES | — |
| `Purpose` | `nvarchar(max)` | YES | — |
| `Recipient` | `nvarchar(max)` | NO | — |
| `RecipientName` | `nvarchar(max)` | YES | — |

#### Table `[SimPaymentTransactions]`

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `AmountMinor` | `bigint` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `FailureReason` | `nvarchar(max)` | YES | — |
| `Method` | `nvarchar(max)` | NO | — |
| `Payer` | `nvarchar(max)` | NO | — |
| `PaymentId` | `uniqueidentifier` | YES | — |
| `Reference` | `nvarchar(450)` | NO | — |
| `RequiresApproval` | `bit` | NO | — |
| `Status` | `nvarchar(max)` | NO | — |

#### Table `[SimPushes]`

| Column | SQL Server Type | Nullable | Key / Constraint |
|---|---|---|---|
| `Id` | `uniqueidentifier` | NO | **PK** |
| `Body` | `nvarchar(max)` | NO | — |
| `CreatedAt` | `datetime2` | NO | — |
| `DeepLink` | `nvarchar(max)` | YES | — |
| `IsRead` | `bit` | NO | — |
| `Title` | `nvarchar(max)` | NO | — |
| `UserId` | `uniqueidentifier` | NO | — |
| `UserName` | `nvarchar(max)` | YES | — |
