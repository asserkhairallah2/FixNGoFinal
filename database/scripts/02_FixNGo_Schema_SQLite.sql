/* ============================================================================
   FixNGo — Integrated Vehicle Roadside Assistance & Car Care Platform
   DEPI (.NET Full Stack Track) Graduation Project
   Database Engine : SQLite 3 (WAL Mode)
   Generated From  : Entity Framework Core 8 AppDbContext (60 Domain Entities)
   ============================================================================ */

PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;
CREATE TABLE "AuditLogs" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_AuditLogs" PRIMARY KEY,
    "ActorId" TEXT NOT NULL,
    "Action" TEXT NOT NULL,
    "EntityType" TEXT NOT NULL,
    "EntityId" TEXT NULL,
    "Reason" TEXT NULL,
    "Note" TEXT NULL,
    "BeforeJson" TEXT NULL,
    "AfterJson" TEXT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "Banks" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Banks" PRIMARY KEY,
    "NameEn" TEXT NOT NULL,
    "NameAr" TEXT NOT NULL,
    "Code" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "CancellationReasons" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_CancellationReasons" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "LabelEn" TEXT NOT NULL,
    "LabelAr" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "ChecklistTemplates" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ChecklistTemplates" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "ItemEn" TEXT NOT NULL,
    "ItemAr" TEXT NOT NULL,
    "Workflow" TEXT NOT NULL,
    "SortOrder" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "Faqs" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Faqs" PRIMARY KEY,
    "QuestionEn" TEXT NOT NULL,
    "QuestionAr" TEXT NOT NULL,
    "AnswerEn" TEXT NOT NULL,
    "AnswerAr" TEXT NOT NULL,
    "SortOrder" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "LegalDocuments" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_LegalDocuments" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "Version" INTEGER NOT NULL,
    "TitleEn" TEXT NOT NULL,
    "TitleAr" TEXT NOT NULL,
    "BodyEn" TEXT NOT NULL,
    "BodyAr" TEXT NOT NULL,
    "UpdatedAt" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "OtpCodes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_OtpCodes" PRIMARY KEY,
    "Target" TEXT NOT NULL,
    "Purpose" TEXT NOT NULL,
    "CodeHash" TEXT NOT NULL,
    "ExpiresAt" TEXT NOT NULL,
    "Attempts" INTEGER NOT NULL,
    "ResendCount" INTEGER NOT NULL,
    "Consumed" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "PlatformSettingsVersions" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_PlatformSettingsVersions" PRIMARY KEY,
    "Version" INTEGER NOT NULL,
    "SettingsJson" TEXT NOT NULL,
    "ChangedBy" TEXT NULL,
    "IsCurrent" INTEGER NOT NULL,
    "EffectiveAt" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "ProblemTypes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ProblemTypes" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "NameEn" TEXT NOT NULL,
    "NameAr" TEXT NOT NULL,
    "RecommendedServiceKey" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "RejectReasons" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_RejectReasons" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "LabelEn" TEXT NOT NULL,
    "LabelAr" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "Reviews" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Reviews" PRIMARY KEY,
    "TargetType" TEXT NOT NULL,
    "ProviderId" TEXT NULL,
    "CenterId" TEXT NULL,
    "CustomerId" TEXT NULL,
    "RequestId" TEXT NULL,
    "BookingId" TEXT NULL,
    "AuthorId" TEXT NOT NULL,
    "Stars" INTEGER NOT NULL,
    "Text" TEXT NULL,
    "IsHidden" INTEGER NOT NULL,
    "Recommend" INTEGER NOT NULL,
    "IsReported" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "Sequences" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Sequences" PRIMARY KEY,
    "Prefix" TEXT NOT NULL,
    "NextValue" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "ServiceTypes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ServiceTypes" PRIMARY KEY,
    "Key" TEXT NOT NULL,
    "NameEn" TEXT NOT NULL,
    "NameAr" TEXT NOT NULL,
    "Kind" TEXT NOT NULL,
    "SortOrder" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "SimMessages" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SimMessages" PRIMARY KEY,
    "Channel" TEXT NOT NULL,
    "Recipient" TEXT NOT NULL,
    "RecipientName" TEXT NULL,
    "Body" TEXT NOT NULL,
    "OtpCode" TEXT NULL,
    "Purpose" TEXT NULL,
    "IsRead" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "SimPaymentTransactions" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SimPaymentTransactions" PRIMARY KEY,
    "Reference" TEXT NOT NULL,
    "Payer" TEXT NOT NULL,
    "Method" TEXT NOT NULL,
    "AmountMinor" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "FailureReason" TEXT NULL,
    "PaymentId" TEXT NULL,
    "RequiresApproval" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "SimPushes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SimPushes" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "UserName" TEXT NULL,
    "Title" TEXT NOT NULL,
    "Body" TEXT NOT NULL,
    "DeepLink" TEXT NULL,
    "IsRead" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "UploadedFiles" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_UploadedFiles" PRIMARY KEY,
    "FileName" TEXT NOT NULL,
    "StoredName" TEXT NOT NULL,
    "ContentType" TEXT NOT NULL,
    "SizeBytes" INTEGER NOT NULL,
    "OwnerId" TEXT NULL,
    "Purpose" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "Users" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Users" PRIMARY KEY,
    "FullName" TEXT NOT NULL,
    "Email" TEXT NOT NULL,
    "Phone" TEXT NULL,
    "PasswordHash" TEXT NOT NULL,
    "Role" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "KycStatus" TEXT NOT NULL,
    "EmailVerified" INTEGER NOT NULL,
    "PhoneVerified" INTEGER NOT NULL,
    "OtpOnLogin" INTEGER NOT NULL,
    "TwoFactorEnabled" INTEGER NOT NULL,
    "TotpEnabled" INTEGER NOT NULL,
    "TwoFactorSecret" TEXT NULL,
    "PendingTotpSecret" TEXT NULL,
    "SmsTwoFactorEnabled" INTEGER NOT NULL,
    "TwoFactorRecoveryHashes" TEXT NULL,
    "IsSuperAdmin" INTEGER NOT NULL,
    "Language" TEXT NOT NULL,
    "Theme" TEXT NOT NULL,
    "Latitude" REAL NULL,
    "Longitude" REAL NULL,
    "AreaLabel" TEXT NULL,
    "LastActiveAt" TEXT NULL,
    "DeletionRequestedAt" TEXT NULL,
    "AvatarFileId" TEXT NULL,
    "RowVersion" BLOB NOT NULL DEFAULT X'0000000000000000',
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "VehicleMakes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_VehicleMakes" PRIMARY KEY,
    "Name" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL
);


CREATE TABLE "FollowUpQuestions" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_FollowUpQuestions" PRIMARY KEY,
    "ServiceTypeId" TEXT NOT NULL,
    "Key" TEXT NOT NULL,
    "QuestionEn" TEXT NOT NULL,
    "QuestionAr" TEXT NOT NULL,
    "AnswerType" TEXT NOT NULL,
    "ChoicesJson" TEXT NULL,
    "EscalatesToP0WhenYes" INTEGER NOT NULL,
    "SortOrder" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_FollowUpQuestions_ServiceTypes_ServiceTypeId" FOREIGN KEY ("ServiceTypeId") REFERENCES "ServiceTypes" ("Id") ON DELETE CASCADE
);


CREATE TABLE "AccountDeletionRequests" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_AccountDeletionRequests" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "ScheduledAt" TEXT NULL,
    "BlockersJson" TEXT NOT NULL,
    "Anonymised" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_AccountDeletionRequests_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "BankAccounts" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_BankAccounts" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "HolderName" TEXT NOT NULL,
    "BankName" TEXT NOT NULL,
    "IbanLast4" TEXT NOT NULL,
    "IbanEncrypted" TEXT NULL,
    "IsDefault" INTEGER NOT NULL,
    "IsVerified" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_BankAccounts_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "DeviceTokens" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_DeviceTokens" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "Token" TEXT NOT NULL,
    "Platform" TEXT NOT NULL,
    "Active" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_DeviceTokens_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "EmergencyEvents" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_EmergencyEvents" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "RequestId" TEXT NULL,
    "Latitude" REAL NOT NULL,
    "Longitude" REAL NOT NULL,
    "Note" TEXT NULL,
    "Resolved" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_EmergencyEvents_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "KycApplications" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_KycApplications" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "Code" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "ApplicantType" TEXT NOT NULL,
    "BusinessName" TEXT NULL,
    "Address" TEXT NULL,
    "Latitude" REAL NULL,
    "Longitude" REAL NULL,
    "ServicesJson" TEXT NOT NULL,
    "ReviewerNote" TEXT NULL,
    "ReviewedBy" TEXT NULL,
    "ReviewedAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_KycApplications_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "NotificationPreferences" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_NotificationPreferences" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "Push" INTEGER NOT NULL,
    "Email" INTEGER NOT NULL,
    "TripsAndSafety" INTEGER NOT NULL,
    "Bookings" INTEGER NOT NULL,
    "Offers" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_NotificationPreferences_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Notifications" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Notifications" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "Type" TEXT NOT NULL,
    "Title" TEXT NOT NULL,
    "Body" TEXT NOT NULL,
    "DeepLink" TEXT NULL,
    "IsRead" INTEGER NOT NULL,
    "ReadAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Notifications_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "PasswordResetTokens" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_PasswordResetTokens" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "TokenHash" TEXT NOT NULL,
    "Purpose" TEXT NOT NULL,
    "ExpiresAt" TEXT NOT NULL,
    "Consumed" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_PasswordResetTokens_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "PaymentMethods" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_PaymentMethods" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "Type" TEXT NOT NULL,
    "Brand" TEXT NULL,
    "Last4" TEXT NULL,
    "ExpMonth" INTEGER NULL,
    "ExpYear" INTEGER NULL,
    "Token" TEXT NULL,
    "Label" TEXT NULL,
    "IsDefault" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_PaymentMethods_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "ProviderProfiles" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ProviderProfiles" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "YearsExperience" INTEGER NOT NULL,
    "ExpertiseJson" TEXT NOT NULL,
    "Latitude" REAL NULL,
    "Longitude" REAL NULL,
    "CoverageRadiusKm" REAL NOT NULL,
    "CoverageArea" TEXT NULL,
    "IsOnline" INTEGER NOT NULL,
    "LastHeartbeatAt" TEXT NULL,
    "Rating" TEXT NOT NULL,
    "RatingCount" INTEGER NOT NULL,
    "CompletedJobs" INTEGER NOT NULL,
    "TruckMake" TEXT NULL,
    "TruckPlate" TEXT NULL,
    "TruckType" TEXT NULL,
    "TruckCapacityTonnes" TEXT NULL,
    "TruckPhotoFileId" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_ProviderProfiles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "SafetyReports" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SafetyReports" PRIMARY KEY,
    "Category" TEXT NOT NULL,
    "ReporterId" TEXT NOT NULL,
    "ReportedUserId" TEXT NULL,
    "RequestId" TEXT NULL,
    "Description" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "ReviewNote" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_SafetyReports_Users_ReportedUserId" FOREIGN KEY ("ReportedUserId") REFERENCES "Users" ("Id"),
    CONSTRAINT "FK_SafetyReports_Users_ReporterId" FOREIGN KEY ("ReporterId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "ServiceCenters" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ServiceCenters" PRIMARY KEY,
    "OwnerId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Address" TEXT NOT NULL,
    "Description" TEXT NULL,
    "Phone" TEXT NOT NULL,
    "Latitude" REAL NULL,
    "Longitude" REAL NULL,
    "LogoFileId" TEXT NULL,
    "PhotoFileId" TEXT NULL,
    "Rating" TEXT NOT NULL,
    "RatingCount" INTEGER NOT NULL,
    "RecommendPercent" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_ServiceCenters_Users_OwnerId" FOREIGN KEY ("OwnerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Sessions" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Sessions" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "RefreshTokenHash" TEXT NOT NULL,
    "ExpiresAt" TEXT NOT NULL,
    "RevokedAt" TEXT NULL,
    "DeviceLabel" TEXT NULL,
    "IpAddress" TEXT NULL,
    "CityLabel" TEXT NULL,
    "IsCurrent" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Sessions_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "SupportTickets" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SupportTickets" PRIMARY KEY,
    "Code" TEXT NOT NULL,
    "UserId" TEXT NOT NULL,
    "Category" TEXT NOT NULL,
    "Subject" TEXT NOT NULL,
    "Description" TEXT NOT NULL,
    "ReferenceType" TEXT NULL,
    "ReferenceId" TEXT NULL,
    "Amount" TEXT NULL,
    "Status" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_SupportTickets_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Vehicles" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Vehicles" PRIMARY KEY,
    "OwnerId" TEXT NOT NULL,
    "Make" TEXT NOT NULL,
    "Model" TEXT NOT NULL,
    "Year" INTEGER NOT NULL,
    "Plate" TEXT NOT NULL,
    "Color" TEXT NOT NULL,
    "Fuel" TEXT NOT NULL,
    "IsPrimary" INTEGER NOT NULL,
    "PhotoFileId" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Vehicles_Users_OwnerId" FOREIGN KEY ("OwnerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Wallets" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Wallets" PRIMARY KEY,
    "UserId" TEXT NOT NULL,
    "RowVersion" BLOB NOT NULL DEFAULT X'0000000000000000',
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Wallets_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "VehicleModels" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_VehicleModels" PRIMARY KEY,
    "MakeId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_VehicleModels_VehicleMakes_MakeId" FOREIGN KEY ("MakeId") REFERENCES "VehicleMakes" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Withdrawals" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Withdrawals" PRIMARY KEY,
    "Code" TEXT NOT NULL,
    "UserId" TEXT NOT NULL,
    "BankAccountId" TEXT NOT NULL,
    "AmountMinor" INTEGER NOT NULL,
    "FeeMinor" INTEGER NOT NULL,
    "NetMinor" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "FailureReason" TEXT NULL,
    "IdempotencyKey" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Withdrawals_BankAccounts_BankAccountId" FOREIGN KEY ("BankAccountId") REFERENCES "BankAccounts" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Withdrawals_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
);


CREATE TABLE "KycDocuments" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_KycDocuments" PRIMARY KEY,
    "ApplicationId" TEXT NOT NULL,
    "DocumentType" TEXT NOT NULL,
    "FileId" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "ReviewNote" TEXT NULL,
    "ReviewedAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_KycDocuments_KycApplications_ApplicationId" FOREIGN KEY ("ApplicationId") REFERENCES "KycApplications" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_KycDocuments_UploadedFiles_FileId" FOREIGN KEY ("FileId") REFERENCES "UploadedFiles" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "SafetyReportAttachments" (
    "AttachmentsId" TEXT NOT NULL,
    "SafetyReportId" TEXT NOT NULL,
    CONSTRAINT "PK_SafetyReportAttachments" PRIMARY KEY ("AttachmentsId", "SafetyReportId"),
    CONSTRAINT "FK_SafetyReportAttachments_SafetyReports_SafetyReportId" FOREIGN KEY ("SafetyReportId") REFERENCES "SafetyReports" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_SafetyReportAttachments_UploadedFiles_AttachmentsId" FOREIGN KEY ("AttachmentsId") REFERENCES "UploadedFiles" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Bays" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Bays" PRIMARY KEY,
    "CenterId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "IsActive" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Bays_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE CASCADE
);


CREATE TABLE "CenterServices" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_CenterServices" PRIMARY KEY,
    "CenterId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Description" TEXT NULL,
    "PriceMinor" INTEGER NOT NULL,
    "DurationMinutes" INTEGER NOT NULL,
    "IsActive" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_CenterServices_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Technicians" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Technicians" PRIMARY KEY,
    "CenterId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Phone" TEXT NOT NULL,
    "IsActive" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Technicians_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE CASCADE
);


CREATE TABLE "WorkingHours" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_WorkingHours" PRIMARY KEY,
    "CenterId" TEXT NOT NULL,
    "DayOfWeek" INTEGER NOT NULL,
    "IsClosed" INTEGER NOT NULL,
    "OpenTime" TEXT NOT NULL,
    "CloseTime" TEXT NOT NULL,
    "IsSpecial" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_WorkingHours_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE CASCADE
);


CREATE TABLE "SupportMessages" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_SupportMessages" PRIMARY KEY,
    "TicketId" TEXT NOT NULL,
    "FromSupport" INTEGER NOT NULL,
    "AuthorName" TEXT NULL,
    "Text" TEXT NOT NULL,
    "FileId" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_SupportMessages_SupportTickets_TicketId" FOREIGN KEY ("TicketId") REFERENCES "SupportTickets" ("Id") ON DELETE CASCADE
);


CREATE TABLE "ServiceRequests" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ServiceRequests" PRIMARY KEY,
    "Code" TEXT NOT NULL,
    "CustomerId" TEXT NOT NULL,
    "VehicleId" TEXT NULL,
    "Kind" TEXT NOT NULL,
    "Priority" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "AssignedProviderId" TEXT NULL,
    "ServiceTypeId" TEXT NULL,
    "Problem" TEXT NULL,
    "AnswersJson" TEXT NULL,
    "Note" TEXT NULL,
    "PickupLatitude" REAL NOT NULL,
    "PickupLongitude" REAL NOT NULL,
    "PickupAddress" TEXT NOT NULL,
    "DestinationLatitude" REAL NULL,
    "DestinationLongitude" REAL NULL,
    "DestinationAddress" TEXT NULL,
    "DistanceKm" REAL NOT NULL,
    "RadiusKm" REAL NOT NULL,
    "SettingsVersion" INTEGER NOT NULL,
    "EstimateMinor" INTEGER NULL,
    "QuoteMinor" INTEGER NULL,
    "PaymentMethod" TEXT NULL,
    "CancellationReason" TEXT NULL,
    "AcceptedAt" TEXT NULL,
    "CompletedAt" TEXT NULL,
    "PendingProviderId" TEXT NULL,
    "PendingOfferId" TEXT NULL,
    "CustomerConfirmDeadlineAt" TEXT NULL,
    "CustomerRejectionCount" INTEGER NOT NULL,
    "SearchExpiresAt" TEXT NULL,
    "CustomerCashConfirmed" INTEGER NOT NULL,
    "RowVersion" BLOB NOT NULL DEFAULT X'0000000000000000',
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_ServiceRequests_Users_AssignedProviderId" FOREIGN KEY ("AssignedProviderId") REFERENCES "Users" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_ServiceRequests_Users_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_ServiceRequests_Vehicles_VehicleId" FOREIGN KEY ("VehicleId") REFERENCES "Vehicles" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "WalletEntries" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_WalletEntries" PRIMARY KEY,
    "WalletId" TEXT NOT NULL,
    "Type" TEXT NOT NULL,
    "AmountMinor" INTEGER NOT NULL,
    "Reference" TEXT NOT NULL,
    "At" TEXT NOT NULL,
    "UserId" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_WalletEntries_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id"),
    CONSTRAINT "FK_WalletEntries_Wallets_WalletId" FOREIGN KEY ("WalletId") REFERENCES "Wallets" ("Id") ON DELETE CASCADE
);


CREATE TABLE "WithdrawalEvents" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_WithdrawalEvents" PRIMARY KEY,
    "WithdrawalId" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "At" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_WithdrawalEvents_Withdrawals_WithdrawalId" FOREIGN KEY ("WithdrawalId") REFERENCES "Withdrawals" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Bookings" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Bookings" PRIMARY KEY,
    "Code" TEXT NOT NULL,
    "CenterId" TEXT NOT NULL,
    "CustomerId" TEXT NOT NULL,
    "ServiceId" TEXT NOT NULL,
    "VehicleId" TEXT NULL,
    "SlotStart" TEXT NOT NULL,
    "SlotEnd" TEXT NOT NULL,
    "PriceMinor" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "Note" TEXT NULL,
    "RejectReason" TEXT NULL,
    "CancelReason" TEXT NULL,
    "CheckedInAt" TEXT NULL,
    "StartedAt" TEXT NULL,
    "CompletedAt" TEXT NULL,
    "RowVersion" BLOB NOT NULL DEFAULT X'0000000000000000',
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Bookings_CenterServices_ServiceId" FOREIGN KEY ("ServiceId") REFERENCES "CenterServices" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Bookings_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Bookings_Users_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Bookings_Vehicles_VehicleId" FOREIGN KEY ("VehicleId") REFERENCES "Vehicles" ("Id")
);


CREATE TABLE "Disputes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Disputes" PRIMARY KEY,
    "RequestId" TEXT NOT NULL,
    "Reason" TEXT NOT NULL,
    "ProposedResolution" TEXT NULL,
    "Resolved" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Disputes_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Offers" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Offers" PRIMARY KEY,
    "RequestId" TEXT NOT NULL,
    "ProviderId" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "ExpiresAt" TEXT NOT NULL,
    "PriceMinor" INTEGER NOT NULL,
    "DistanceKm" REAL NOT NULL,
    "EtaMinutes" INTEGER NOT NULL,
    "Score" REAL NOT NULL,
    "IsP0" INTEGER NOT NULL,
    "CustomerSelected" INTEGER NOT NULL,
    "DeclineReason" TEXT NULL,
    "RowVersion" BLOB NOT NULL DEFAULT X'0000000000000000',
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Offers_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_Offers_Users_ProviderId" FOREIGN KEY ("ProviderId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Quotes" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Quotes" PRIMARY KEY,
    "RequestId" TEXT NOT NULL,
    "Version" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "Diagnosis" TEXT NULL,
    "CalloutMinor" INTEGER NOT NULL,
    "LaborMinor" INTEGER NOT NULL,
    "PartsMinor" INTEGER NOT NULL,
    "ServiceFeeMinor" INTEGER NOT NULL,
    "TotalMinor" INTEGER NOT NULL,
    "ProviderNetMinor" INTEGER NOT NULL,
    "CreatedBy" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Quotes_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE
);


CREATE TABLE "RequestEvents" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_RequestEvents" PRIMARY KEY,
    "RequestId" TEXT NOT NULL,
    "Status" TEXT NOT NULL,
    "Note" TEXT NULL,
    "ActorId" TEXT NULL,
    "At" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_RequestEvents_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE
);


CREATE TABLE "RequestPhotos" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_RequestPhotos" PRIMARY KEY,
    "RequestId" TEXT NOT NULL,
    "FileId" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_RequestPhotos_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_RequestPhotos_UploadedFiles_FileId" FOREIGN KEY ("FileId") REFERENCES "UploadedFiles" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "ChatThreads" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ChatThreads" PRIMARY KEY,
    "RequestId" TEXT NULL,
    "BookingId" TEXT NULL,
    "CustomerId" TEXT NOT NULL,
    "CounterpartId" TEXT NOT NULL,
    "IsReadOnly" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_ChatThreads_Bookings_BookingId" FOREIGN KEY ("BookingId") REFERENCES "Bookings" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_ChatThreads_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE CASCADE
);


CREATE TABLE "Invoices" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Invoices" PRIMARY KEY,
    "Number" TEXT NOT NULL,
    "RequestId" TEXT NULL,
    "BookingId" TEXT NULL,
    "CustomerId" TEXT NOT NULL,
    "SubtotalMinor" INTEGER NOT NULL,
    "ServiceFeeMinor" INTEGER NOT NULL,
    "TotalMinor" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "Method" TEXT NULL,
    "LinesJson" TEXT NULL,
    "CustomerCashConfirmed" INTEGER NOT NULL,
    "IssuedAt" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Invoices_Bookings_BookingId" FOREIGN KEY ("BookingId") REFERENCES "Bookings" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Invoices_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Payments" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Payments" PRIMARY KEY,
    "RequestId" TEXT NULL,
    "BookingId" TEXT NULL,
    "PayerId" TEXT NOT NULL,
    "Method" TEXT NOT NULL,
    "MethodReference" TEXT NULL,
    "AmountMinor" INTEGER NOT NULL,
    "Status" TEXT NOT NULL,
    "FailureReason" TEXT NULL,
    "GatewayTransactionId" TEXT NULL,
    "IdempotencyKey" TEXT NULL,
    "SettledAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Payments_Bookings_BookingId" FOREIGN KEY ("BookingId") REFERENCES "Bookings" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Payments_ServiceRequests_RequestId" FOREIGN KEY ("RequestId") REFERENCES "ServiceRequests" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "WorkOrders" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_WorkOrders" PRIMARY KEY,
    "Code" TEXT NOT NULL,
    "BookingId" TEXT NOT NULL,
    "CenterId" TEXT NOT NULL,
    "BayId" TEXT NULL,
    "TechnicianId" TEXT NULL,
    "Status" TEXT NOT NULL,
    "ChecklistJson" TEXT NULL,
    "Notes" TEXT NULL,
    "SupervisorReviewed" INTEGER NOT NULL,
    "StartedAt" TEXT NULL,
    "ReadyAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_WorkOrders_Bays_BayId" FOREIGN KEY ("BayId") REFERENCES "Bays" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_WorkOrders_Bookings_BookingId" FOREIGN KEY ("BookingId") REFERENCES "Bookings" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_WorkOrders_ServiceCenters_CenterId" FOREIGN KEY ("CenterId") REFERENCES "ServiceCenters" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_WorkOrders_Technicians_TechnicianId" FOREIGN KEY ("TechnicianId") REFERENCES "Technicians" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "QuoteLines" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_QuoteLines" PRIMARY KEY,
    "QuoteId" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Quantity" INTEGER NOT NULL,
    "UnitPriceMinor" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_QuoteLines_Quotes_QuoteId" FOREIGN KEY ("QuoteId") REFERENCES "Quotes" ("Id") ON DELETE CASCADE
);


CREATE TABLE "ChatMessages" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_ChatMessages" PRIMARY KEY,
    "ThreadId" TEXT NOT NULL,
    "SenderId" TEXT NOT NULL,
    "MessageType" TEXT NOT NULL,
    "Text" TEXT NULL,
    "Latitude" REAL NULL,
    "Longitude" REAL NULL,
    "FileId" TEXT NULL,
    "ReadAt" TEXT NULL,
    "SentAt" TEXT NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_ChatMessages_ChatThreads_ThreadId" FOREIGN KEY ("ThreadId") REFERENCES "ChatThreads" ("Id") ON DELETE CASCADE
);


CREATE TABLE "PaymentReviews" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_PaymentReviews" PRIMARY KEY,
    "PaymentId" TEXT NULL,
    "DisputeId" TEXT NULL,
    "RequestId" TEXT NOT NULL,
    "CustomerConfirmedMinor" INTEGER NOT NULL,
    "ProviderCollectedMinor" INTEGER NOT NULL,
    "RecordedMinor" INTEGER NOT NULL,
    "AdjustedMinor" INTEGER NULL,
    "Status" TEXT NOT NULL,
    "Note" TEXT NULL,
    "ReviewedBy" TEXT NULL,
    "ReviewedAt" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_PaymentReviews_Disputes_DisputeId" FOREIGN KEY ("DisputeId") REFERENCES "Disputes" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_PaymentReviews_Payments_PaymentId" FOREIGN KEY ("PaymentId") REFERENCES "Payments" ("Id") ON DELETE RESTRICT
);


CREATE INDEX "IX_AccountDeletionRequests_UserId" ON "AccountDeletionRequests" ("UserId");


CREATE INDEX "IX_BankAccounts_UserId" ON "BankAccounts" ("UserId");


CREATE UNIQUE INDEX "IX_Banks_Code" ON "Banks" ("Code");


CREATE INDEX "IX_Bays_CenterId" ON "Bays" ("CenterId");


CREATE INDEX "IX_Bookings_CenterId" ON "Bookings" ("CenterId");


CREATE UNIQUE INDEX "IX_Bookings_Code" ON "Bookings" ("Code");


CREATE INDEX "IX_Bookings_CustomerId" ON "Bookings" ("CustomerId");


CREATE INDEX "IX_Bookings_ServiceId" ON "Bookings" ("ServiceId");


CREATE INDEX "IX_Bookings_VehicleId" ON "Bookings" ("VehicleId");


CREATE UNIQUE INDEX "IX_CancellationReasons_Key" ON "CancellationReasons" ("Key");


CREATE INDEX "IX_CenterServices_CenterId" ON "CenterServices" ("CenterId");


CREATE INDEX "IX_ChatMessages_ThreadId" ON "ChatMessages" ("ThreadId");


CREATE INDEX "IX_ChatThreads_BookingId" ON "ChatThreads" ("BookingId");


CREATE INDEX "IX_ChatThreads_RequestId" ON "ChatThreads" ("RequestId");


CREATE INDEX "IX_DeviceTokens_UserId" ON "DeviceTokens" ("UserId");


CREATE INDEX "IX_Disputes_RequestId" ON "Disputes" ("RequestId");


CREATE INDEX "IX_EmergencyEvents_UserId" ON "EmergencyEvents" ("UserId");


CREATE INDEX "IX_FollowUpQuestions_ServiceTypeId" ON "FollowUpQuestions" ("ServiceTypeId");


CREATE INDEX "IX_Invoices_BookingId" ON "Invoices" ("BookingId");


CREATE UNIQUE INDEX "IX_Invoices_Number" ON "Invoices" ("Number");


CREATE INDEX "IX_Invoices_RequestId" ON "Invoices" ("RequestId");


CREATE UNIQUE INDEX "IX_KycApplications_Code" ON "KycApplications" ("Code");


CREATE INDEX "IX_KycApplications_UserId" ON "KycApplications" ("UserId");


CREATE INDEX "IX_KycDocuments_ApplicationId" ON "KycDocuments" ("ApplicationId");


CREATE INDEX "IX_KycDocuments_FileId" ON "KycDocuments" ("FileId");


CREATE UNIQUE INDEX "IX_LegalDocuments_Key_Version" ON "LegalDocuments" ("Key", "Version");


CREATE UNIQUE INDEX "IX_NotificationPreferences_UserId" ON "NotificationPreferences" ("UserId");


CREATE INDEX "IX_Notifications_UserId" ON "Notifications" ("UserId");


CREATE INDEX "IX_Offers_ProviderId" ON "Offers" ("ProviderId");


CREATE UNIQUE INDEX "IX_Offers_RequestId_ProviderId" ON "Offers" ("RequestId", "ProviderId");


CREATE INDEX "IX_OtpCodes_Target_Purpose_CreatedAt" ON "OtpCodes" ("Target", "Purpose", "CreatedAt");


CREATE INDEX "IX_PasswordResetTokens_TokenHash" ON "PasswordResetTokens" ("TokenHash");


CREATE INDEX "IX_PasswordResetTokens_UserId" ON "PasswordResetTokens" ("UserId");


CREATE INDEX "IX_PaymentMethods_UserId" ON "PaymentMethods" ("UserId");


CREATE INDEX "IX_PaymentReviews_DisputeId" ON "PaymentReviews" ("DisputeId");


CREATE INDEX "IX_PaymentReviews_PaymentId" ON "PaymentReviews" ("PaymentId");


CREATE INDEX "IX_Payments_BookingId" ON "Payments" ("BookingId");


CREATE UNIQUE INDEX "IX_Payments_IdempotencyKey" ON "Payments" ("IdempotencyKey") WHERE [IdempotencyKey] IS NOT NULL;


CREATE INDEX "IX_Payments_RequestId" ON "Payments" ("RequestId");


CREATE UNIQUE INDEX "IX_PlatformSettingsVersions_Version" ON "PlatformSettingsVersions" ("Version");


CREATE UNIQUE INDEX "IX_ProblemTypes_Key" ON "ProblemTypes" ("Key");


CREATE UNIQUE INDEX "IX_ProviderProfiles_UserId" ON "ProviderProfiles" ("UserId");


CREATE INDEX "IX_QuoteLines_QuoteId" ON "QuoteLines" ("QuoteId");


CREATE UNIQUE INDEX "IX_Quotes_RequestId_Version" ON "Quotes" ("RequestId", "Version");


CREATE UNIQUE INDEX "IX_RejectReasons_Key" ON "RejectReasons" ("Key");


CREATE INDEX "IX_RequestEvents_RequestId" ON "RequestEvents" ("RequestId");


CREATE INDEX "IX_RequestPhotos_FileId" ON "RequestPhotos" ("FileId");


CREATE INDEX "IX_RequestPhotos_RequestId" ON "RequestPhotos" ("RequestId");


CREATE UNIQUE INDEX "IX_Reviews_RequestId_AuthorId" ON "Reviews" ("RequestId", "AuthorId") WHERE [RequestId] IS NOT NULL;


CREATE INDEX "IX_SafetyReportAttachments_SafetyReportId" ON "SafetyReportAttachments" ("SafetyReportId");


CREATE INDEX "IX_SafetyReports_ReportedUserId" ON "SafetyReports" ("ReportedUserId");


CREATE INDEX "IX_SafetyReports_ReporterId" ON "SafetyReports" ("ReporterId");


CREATE UNIQUE INDEX "IX_Sequences_Prefix" ON "Sequences" ("Prefix");


CREATE INDEX "IX_ServiceCenters_OwnerId" ON "ServiceCenters" ("OwnerId");


CREATE INDEX "IX_ServiceRequests_AssignedProviderId" ON "ServiceRequests" ("AssignedProviderId");


CREATE UNIQUE INDEX "IX_ServiceRequests_Code" ON "ServiceRequests" ("Code");


CREATE INDEX "IX_ServiceRequests_CustomerId" ON "ServiceRequests" ("CustomerId");


CREATE INDEX "IX_ServiceRequests_Status_CreatedAt" ON "ServiceRequests" ("Status", "CreatedAt");


CREATE INDEX "IX_ServiceRequests_VehicleId" ON "ServiceRequests" ("VehicleId");


CREATE UNIQUE INDEX "IX_ServiceTypes_Key" ON "ServiceTypes" ("Key");


CREATE INDEX "IX_Sessions_RefreshTokenHash" ON "Sessions" ("RefreshTokenHash");


CREATE INDEX "IX_Sessions_UserId" ON "Sessions" ("UserId");


CREATE UNIQUE INDEX "IX_SimPaymentTransactions_Reference" ON "SimPaymentTransactions" ("Reference");


CREATE INDEX "IX_SupportMessages_TicketId" ON "SupportMessages" ("TicketId");


CREATE UNIQUE INDEX "IX_SupportTickets_Code" ON "SupportTickets" ("Code");


CREATE INDEX "IX_SupportTickets_UserId" ON "SupportTickets" ("UserId");


CREATE INDEX "IX_Technicians_CenterId" ON "Technicians" ("CenterId");


CREATE UNIQUE INDEX "IX_UploadedFiles_StoredName" ON "UploadedFiles" ("StoredName");


CREATE UNIQUE INDEX "IX_Users_Email" ON "Users" ("Email");


CREATE UNIQUE INDEX "IX_Users_Phone" ON "Users" ("Phone") WHERE [Phone] IS NOT NULL;


CREATE UNIQUE INDEX "IX_VehicleMakes_Name" ON "VehicleMakes" ("Name");


CREATE INDEX "IX_VehicleModels_MakeId" ON "VehicleModels" ("MakeId");


CREATE UNIQUE INDEX "IX_Vehicles_OwnerId_Plate" ON "Vehicles" ("OwnerId", "Plate");


CREATE INDEX "IX_WalletEntries_UserId" ON "WalletEntries" ("UserId");


CREATE INDEX "IX_WalletEntries_WalletId" ON "WalletEntries" ("WalletId");


CREATE UNIQUE INDEX "IX_Wallets_UserId" ON "Wallets" ("UserId");


CREATE INDEX "IX_WithdrawalEvents_WithdrawalId" ON "WithdrawalEvents" ("WithdrawalId");


CREATE INDEX "IX_Withdrawals_BankAccountId" ON "Withdrawals" ("BankAccountId");


CREATE UNIQUE INDEX "IX_Withdrawals_Code" ON "Withdrawals" ("Code");


CREATE UNIQUE INDEX "IX_Withdrawals_IdempotencyKey" ON "Withdrawals" ("IdempotencyKey") WHERE [IdempotencyKey] IS NOT NULL;


CREATE INDEX "IX_Withdrawals_UserId" ON "Withdrawals" ("UserId");


CREATE INDEX "IX_WorkingHours_CenterId" ON "WorkingHours" ("CenterId");


CREATE INDEX "IX_WorkOrders_BayId" ON "WorkOrders" ("BayId");


CREATE INDEX "IX_WorkOrders_BookingId" ON "WorkOrders" ("BookingId");


CREATE INDEX "IX_WorkOrders_CenterId" ON "WorkOrders" ("CenterId");


CREATE UNIQUE INDEX "IX_WorkOrders_Code" ON "WorkOrders" ("Code");


CREATE INDEX "IX_WorkOrders_TechnicianId" ON "WorkOrders" ("TechnicianId");


