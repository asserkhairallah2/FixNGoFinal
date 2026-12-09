/* ============================================================================
   FixNGo — Integrated Vehicle Roadside Assistance & Car Care Platform
   DEPI (.NET Full Stack Track) Graduation Project
   Database Engine : Microsoft SQL Server (T-SQL)
   Generated From  : Entity Framework Core 8 AppDbContext (60 Domain Entities)
   ============================================================================ */

IF DB_ID(N'FixNGoDb') IS NULL
BEGIN
    CREATE DATABASE [FixNGoDb];
END;
GO

USE [FixNGoDb];
GO
CREATE TABLE [AuditLogs] (
    [Id] uniqueidentifier NOT NULL,
    [ActorId] uniqueidentifier NOT NULL,
    [Action] nvarchar(max) NOT NULL,
    [EntityType] nvarchar(max) NOT NULL,
    [EntityId] nvarchar(max) NULL,
    [Reason] nvarchar(max) NULL,
    [Note] nvarchar(max) NULL,
    [BeforeJson] nvarchar(max) NULL,
    [AfterJson] nvarchar(max) NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_AuditLogs] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [Banks] (
    [Id] uniqueidentifier NOT NULL,
    [NameEn] nvarchar(max) NOT NULL,
    [NameAr] nvarchar(max) NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Banks] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [CancellationReasons] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(450) NOT NULL,
    [LabelEn] nvarchar(max) NOT NULL,
    [LabelAr] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_CancellationReasons] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [ChecklistTemplates] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(max) NOT NULL,
    [ItemEn] nvarchar(max) NOT NULL,
    [ItemAr] nvarchar(max) NOT NULL,
    [Workflow] nvarchar(max) NOT NULL,
    [SortOrder] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ChecklistTemplates] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [Faqs] (
    [Id] uniqueidentifier NOT NULL,
    [QuestionEn] nvarchar(max) NOT NULL,
    [QuestionAr] nvarchar(max) NOT NULL,
    [AnswerEn] nvarchar(max) NOT NULL,
    [AnswerAr] nvarchar(max) NOT NULL,
    [SortOrder] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Faqs] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [LegalDocuments] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(450) NOT NULL,
    [Version] int NOT NULL,
    [TitleEn] nvarchar(max) NOT NULL,
    [TitleAr] nvarchar(max) NOT NULL,
    [BodyEn] nvarchar(max) NOT NULL,
    [BodyAr] nvarchar(max) NOT NULL,
    [UpdatedAt] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_LegalDocuments] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [OtpCodes] (
    [Id] uniqueidentifier NOT NULL,
    [Target] nvarchar(450) NOT NULL,
    [Purpose] nvarchar(450) NOT NULL,
    [CodeHash] nvarchar(max) NOT NULL,
    [ExpiresAt] datetime2 NOT NULL,
    [Attempts] int NOT NULL,
    [ResendCount] int NOT NULL,
    [Consumed] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_OtpCodes] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [PlatformSettingsVersions] (
    [Id] uniqueidentifier NOT NULL,
    [Version] int NOT NULL,
    [SettingsJson] nvarchar(max) NOT NULL,
    [ChangedBy] uniqueidentifier NULL,
    [IsCurrent] bit NOT NULL,
    [EffectiveAt] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_PlatformSettingsVersions] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [ProblemTypes] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(450) NOT NULL,
    [NameEn] nvarchar(max) NOT NULL,
    [NameAr] nvarchar(max) NOT NULL,
    [RecommendedServiceKey] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ProblemTypes] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [RejectReasons] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(450) NOT NULL,
    [LabelEn] nvarchar(max) NOT NULL,
    [LabelAr] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_RejectReasons] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [Reviews] (
    [Id] uniqueidentifier NOT NULL,
    [TargetType] nvarchar(max) NOT NULL,
    [ProviderId] uniqueidentifier NULL,
    [CenterId] uniqueidentifier NULL,
    [CustomerId] uniqueidentifier NULL,
    [RequestId] uniqueidentifier NULL,
    [BookingId] uniqueidentifier NULL,
    [AuthorId] uniqueidentifier NOT NULL,
    [Stars] int NOT NULL,
    [Text] nvarchar(max) NULL,
    [IsHidden] bit NOT NULL,
    [Recommend] bit NOT NULL,
    [IsReported] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Reviews] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [Sequences] (
    [Id] uniqueidentifier NOT NULL,
    [Prefix] nvarchar(450) NOT NULL,
    [NextValue] bigint NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Sequences] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [ServiceTypes] (
    [Id] uniqueidentifier NOT NULL,
    [Key] nvarchar(450) NOT NULL,
    [NameEn] nvarchar(max) NOT NULL,
    [NameAr] nvarchar(max) NOT NULL,
    [Kind] nvarchar(max) NOT NULL,
    [SortOrder] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ServiceTypes] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [SimMessages] (
    [Id] uniqueidentifier NOT NULL,
    [Channel] nvarchar(max) NOT NULL,
    [Recipient] nvarchar(max) NOT NULL,
    [RecipientName] nvarchar(max) NULL,
    [Body] nvarchar(max) NOT NULL,
    [OtpCode] nvarchar(max) NULL,
    [Purpose] nvarchar(max) NULL,
    [IsRead] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SimMessages] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [SimPaymentTransactions] (
    [Id] uniqueidentifier NOT NULL,
    [Reference] nvarchar(450) NOT NULL,
    [Payer] nvarchar(max) NOT NULL,
    [Method] nvarchar(max) NOT NULL,
    [AmountMinor] bigint NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [FailureReason] nvarchar(max) NULL,
    [PaymentId] uniqueidentifier NULL,
    [RequiresApproval] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SimPaymentTransactions] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [SimPushes] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [UserName] nvarchar(max) NULL,
    [Title] nvarchar(max) NOT NULL,
    [Body] nvarchar(max) NOT NULL,
    [DeepLink] nvarchar(max) NULL,
    [IsRead] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SimPushes] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [UploadedFiles] (
    [Id] uniqueidentifier NOT NULL,
    [FileName] nvarchar(max) NOT NULL,
    [StoredName] nvarchar(450) NOT NULL,
    [ContentType] nvarchar(max) NOT NULL,
    [SizeBytes] bigint NOT NULL,
    [OwnerId] uniqueidentifier NULL,
    [Purpose] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_UploadedFiles] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [Users] (
    [Id] uniqueidentifier NOT NULL,
    [FullName] nvarchar(120) NOT NULL,
    [Email] nvarchar(254) NOT NULL,
    [Phone] nvarchar(450) NULL,
    [PasswordHash] nvarchar(256) NOT NULL,
    [Role] nvarchar(max) NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [KycStatus] nvarchar(max) NOT NULL,
    [EmailVerified] bit NOT NULL,
    [PhoneVerified] bit NOT NULL,
    [OtpOnLogin] bit NOT NULL,
    [TwoFactorEnabled] bit NOT NULL,
    [TotpEnabled] bit NOT NULL,
    [TwoFactorSecret] nvarchar(max) NULL,
    [PendingTotpSecret] nvarchar(max) NULL,
    [SmsTwoFactorEnabled] bit NOT NULL,
    [TwoFactorRecoveryHashes] nvarchar(max) NULL,
    [IsSuperAdmin] bit NOT NULL,
    [Language] nvarchar(max) NOT NULL,
    [Theme] nvarchar(max) NOT NULL,
    [Latitude] float NULL,
    [Longitude] float NULL,
    [AreaLabel] nvarchar(max) NULL,
    [LastActiveAt] datetime2 NULL,
    [DeletionRequestedAt] datetime2 NULL,
    [AvatarFileId] nvarchar(max) NULL,
    [RowVersion] rowversion NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Users] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [VehicleMakes] (
    [Id] uniqueidentifier NOT NULL,
    [Name] nvarchar(450) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_VehicleMakes] PRIMARY KEY ([Id])
);
GO


CREATE TABLE [FollowUpQuestions] (
    [Id] uniqueidentifier NOT NULL,
    [ServiceTypeId] uniqueidentifier NOT NULL,
    [Key] nvarchar(max) NOT NULL,
    [QuestionEn] nvarchar(max) NOT NULL,
    [QuestionAr] nvarchar(max) NOT NULL,
    [AnswerType] nvarchar(max) NOT NULL,
    [ChoicesJson] nvarchar(max) NULL,
    [EscalatesToP0WhenYes] bit NOT NULL,
    [SortOrder] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_FollowUpQuestions] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_FollowUpQuestions_ServiceTypes_ServiceTypeId] FOREIGN KEY ([ServiceTypeId]) REFERENCES [ServiceTypes] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [AccountDeletionRequests] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [ScheduledAt] datetime2 NULL,
    [BlockersJson] nvarchar(max) NOT NULL,
    [Anonymised] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_AccountDeletionRequests] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_AccountDeletionRequests_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [BankAccounts] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [HolderName] nvarchar(max) NOT NULL,
    [BankName] nvarchar(max) NOT NULL,
    [IbanLast4] nvarchar(max) NOT NULL,
    [IbanEncrypted] nvarchar(max) NULL,
    [IsDefault] bit NOT NULL,
    [IsVerified] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_BankAccounts] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_BankAccounts_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [DeviceTokens] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Token] nvarchar(max) NOT NULL,
    [Platform] nvarchar(max) NOT NULL,
    [Active] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_DeviceTokens] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_DeviceTokens_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [EmergencyEvents] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NULL,
    [Latitude] float NOT NULL,
    [Longitude] float NOT NULL,
    [Note] nvarchar(max) NULL,
    [Resolved] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_EmergencyEvents] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_EmergencyEvents_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [KycApplications] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [ApplicantType] nvarchar(max) NOT NULL,
    [BusinessName] nvarchar(max) NULL,
    [Address] nvarchar(max) NULL,
    [Latitude] float NULL,
    [Longitude] float NULL,
    [ServicesJson] nvarchar(max) NOT NULL,
    [ReviewerNote] nvarchar(max) NULL,
    [ReviewedBy] uniqueidentifier NULL,
    [ReviewedAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_KycApplications] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_KycApplications_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [NotificationPreferences] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Push] bit NOT NULL,
    [Email] bit NOT NULL,
    [TripsAndSafety] bit NOT NULL,
    [Bookings] bit NOT NULL,
    [Offers] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_NotificationPreferences] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_NotificationPreferences_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Notifications] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Type] nvarchar(max) NOT NULL,
    [Title] nvarchar(max) NOT NULL,
    [Body] nvarchar(max) NOT NULL,
    [DeepLink] nvarchar(max) NULL,
    [IsRead] bit NOT NULL,
    [ReadAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Notifications] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Notifications_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [PasswordResetTokens] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [TokenHash] nvarchar(450) NOT NULL,
    [Purpose] nvarchar(max) NOT NULL,
    [ExpiresAt] datetime2 NOT NULL,
    [Consumed] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_PasswordResetTokens] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_PasswordResetTokens_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [PaymentMethods] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Type] nvarchar(max) NOT NULL,
    [Brand] nvarchar(max) NULL,
    [Last4] nvarchar(max) NULL,
    [ExpMonth] int NULL,
    [ExpYear] int NULL,
    [Token] nvarchar(max) NULL,
    [Label] nvarchar(max) NULL,
    [IsDefault] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_PaymentMethods] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_PaymentMethods_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [ProviderProfiles] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [YearsExperience] int NOT NULL,
    [ExpertiseJson] nvarchar(max) NOT NULL,
    [Latitude] float NULL,
    [Longitude] float NULL,
    [CoverageRadiusKm] float NOT NULL,
    [CoverageArea] nvarchar(max) NULL,
    [IsOnline] bit NOT NULL,
    [LastHeartbeatAt] datetime2 NULL,
    [Rating] decimal(18,2) NOT NULL,
    [RatingCount] int NOT NULL,
    [CompletedJobs] int NOT NULL,
    [TruckMake] nvarchar(max) NULL,
    [TruckPlate] nvarchar(max) NULL,
    [TruckType] nvarchar(max) NULL,
    [TruckCapacityTonnes] decimal(18,2) NULL,
    [TruckPhotoFileId] nvarchar(max) NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ProviderProfiles] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_ProviderProfiles_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [SafetyReports] (
    [Id] uniqueidentifier NOT NULL,
    [Category] nvarchar(max) NOT NULL,
    [ReporterId] uniqueidentifier NOT NULL,
    [ReportedUserId] uniqueidentifier NULL,
    [RequestId] uniqueidentifier NULL,
    [Description] nvarchar(max) NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [ReviewNote] nvarchar(max) NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SafetyReports] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_SafetyReports_Users_ReportedUserId] FOREIGN KEY ([ReportedUserId]) REFERENCES [Users] ([Id]),
    CONSTRAINT [FK_SafetyReports_Users_ReporterId] FOREIGN KEY ([ReporterId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [ServiceCenters] (
    [Id] uniqueidentifier NOT NULL,
    [OwnerId] uniqueidentifier NOT NULL,
    [Name] nvarchar(160) NOT NULL,
    [Address] nvarchar(max) NOT NULL,
    [Description] nvarchar(max) NULL,
    [Phone] nvarchar(max) NOT NULL,
    [Latitude] float NULL,
    [Longitude] float NULL,
    [LogoFileId] nvarchar(max) NULL,
    [PhotoFileId] nvarchar(max) NULL,
    [Rating] decimal(18,2) NOT NULL,
    [RatingCount] int NOT NULL,
    [RecommendPercent] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ServiceCenters] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_ServiceCenters_Users_OwnerId] FOREIGN KEY ([OwnerId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [Sessions] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [RefreshTokenHash] nvarchar(128) NOT NULL,
    [ExpiresAt] datetime2 NOT NULL,
    [RevokedAt] datetime2 NULL,
    [DeviceLabel] nvarchar(max) NULL,
    [IpAddress] nvarchar(max) NULL,
    [CityLabel] nvarchar(max) NULL,
    [IsCurrent] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Sessions] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Sessions_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [SupportTickets] (
    [Id] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [Category] nvarchar(max) NOT NULL,
    [Subject] nvarchar(max) NOT NULL,
    [Description] nvarchar(max) NOT NULL,
    [ReferenceType] nvarchar(max) NULL,
    [ReferenceId] uniqueidentifier NULL,
    [Amount] decimal(18,2) NULL,
    [Status] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SupportTickets] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_SupportTickets_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Vehicles] (
    [Id] uniqueidentifier NOT NULL,
    [OwnerId] uniqueidentifier NOT NULL,
    [Make] nvarchar(max) NOT NULL,
    [Model] nvarchar(max) NOT NULL,
    [Year] int NOT NULL,
    [Plate] nvarchar(20) NOT NULL,
    [Color] nvarchar(max) NOT NULL,
    [Fuel] nvarchar(max) NOT NULL,
    [IsPrimary] bit NOT NULL,
    [PhotoFileId] nvarchar(max) NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Vehicles] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Vehicles_Users_OwnerId] FOREIGN KEY ([OwnerId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [Wallets] (
    [Id] uniqueidentifier NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [RowVersion] rowversion NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Wallets] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Wallets_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [VehicleModels] (
    [Id] uniqueidentifier NOT NULL,
    [MakeId] uniqueidentifier NOT NULL,
    [Name] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_VehicleModels] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_VehicleModels_VehicleMakes_MakeId] FOREIGN KEY ([MakeId]) REFERENCES [VehicleMakes] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Withdrawals] (
    [Id] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [UserId] uniqueidentifier NOT NULL,
    [BankAccountId] uniqueidentifier NOT NULL,
    [AmountMinor] bigint NOT NULL,
    [FeeMinor] bigint NOT NULL,
    [NetMinor] bigint NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [FailureReason] nvarchar(max) NULL,
    [IdempotencyKey] nvarchar(450) NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Withdrawals] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Withdrawals_BankAccounts_BankAccountId] FOREIGN KEY ([BankAccountId]) REFERENCES [BankAccounts] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Withdrawals_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [KycDocuments] (
    [Id] uniqueidentifier NOT NULL,
    [ApplicationId] uniqueidentifier NOT NULL,
    [DocumentType] nvarchar(max) NOT NULL,
    [FileId] uniqueidentifier NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [ReviewNote] nvarchar(max) NULL,
    [ReviewedAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_KycDocuments] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_KycDocuments_KycApplications_ApplicationId] FOREIGN KEY ([ApplicationId]) REFERENCES [KycApplications] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_KycDocuments_UploadedFiles_FileId] FOREIGN KEY ([FileId]) REFERENCES [UploadedFiles] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [SafetyReportAttachments] (
    [AttachmentsId] uniqueidentifier NOT NULL,
    [SafetyReportId] uniqueidentifier NOT NULL,
    CONSTRAINT [PK_SafetyReportAttachments] PRIMARY KEY ([AttachmentsId], [SafetyReportId]),
    CONSTRAINT [FK_SafetyReportAttachments_SafetyReports_SafetyReportId] FOREIGN KEY ([SafetyReportId]) REFERENCES [SafetyReports] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_SafetyReportAttachments_UploadedFiles_AttachmentsId] FOREIGN KEY ([AttachmentsId]) REFERENCES [UploadedFiles] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Bays] (
    [Id] uniqueidentifier NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [Name] nvarchar(max) NOT NULL,
    [IsActive] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Bays] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Bays_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [CenterServices] (
    [Id] uniqueidentifier NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [Name] nvarchar(max) NOT NULL,
    [Description] nvarchar(max) NULL,
    [PriceMinor] bigint NOT NULL,
    [DurationMinutes] int NOT NULL,
    [IsActive] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_CenterServices] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_CenterServices_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Technicians] (
    [Id] uniqueidentifier NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [Name] nvarchar(max) NOT NULL,
    [Phone] nvarchar(max) NOT NULL,
    [IsActive] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Technicians] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Technicians_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [WorkingHours] (
    [Id] uniqueidentifier NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [DayOfWeek] int NOT NULL,
    [IsClosed] bit NOT NULL,
    [OpenTime] time NOT NULL,
    [CloseTime] time NOT NULL,
    [IsSpecial] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_WorkingHours] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_WorkingHours_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [SupportMessages] (
    [Id] uniqueidentifier NOT NULL,
    [TicketId] uniqueidentifier NOT NULL,
    [FromSupport] bit NOT NULL,
    [AuthorName] nvarchar(max) NULL,
    [Text] nvarchar(max) NOT NULL,
    [FileId] uniqueidentifier NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_SupportMessages] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_SupportMessages_SupportTickets_TicketId] FOREIGN KEY ([TicketId]) REFERENCES [SupportTickets] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [ServiceRequests] (
    [Id] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [CustomerId] uniqueidentifier NOT NULL,
    [VehicleId] uniqueidentifier NULL,
    [Kind] nvarchar(max) NOT NULL,
    [Priority] nvarchar(max) NOT NULL,
    [Status] nvarchar(450) NOT NULL,
    [AssignedProviderId] uniqueidentifier NULL,
    [ServiceTypeId] uniqueidentifier NULL,
    [Problem] nvarchar(max) NULL,
    [AnswersJson] nvarchar(max) NULL,
    [Note] nvarchar(max) NULL,
    [PickupLatitude] float NOT NULL,
    [PickupLongitude] float NOT NULL,
    [PickupAddress] nvarchar(max) NOT NULL,
    [DestinationLatitude] float NULL,
    [DestinationLongitude] float NULL,
    [DestinationAddress] nvarchar(max) NULL,
    [DistanceKm] float NOT NULL,
    [RadiusKm] float NOT NULL,
    [SettingsVersion] int NOT NULL,
    [EstimateMinor] bigint NULL,
    [QuoteMinor] bigint NULL,
    [PaymentMethod] nvarchar(max) NULL,
    [CancellationReason] nvarchar(max) NULL,
    [AcceptedAt] datetime2 NULL,
    [CompletedAt] datetime2 NULL,
    [PendingProviderId] uniqueidentifier NULL,
    [PendingOfferId] uniqueidentifier NULL,
    [CustomerConfirmDeadlineAt] datetime2 NULL,
    [CustomerRejectionCount] int NOT NULL,
    [SearchExpiresAt] datetime2 NULL,
    [CustomerCashConfirmed] bit NOT NULL,
    [RowVersion] rowversion NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ServiceRequests] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_ServiceRequests_Users_AssignedProviderId] FOREIGN KEY ([AssignedProviderId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_ServiceRequests_Users_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_ServiceRequests_Vehicles_VehicleId] FOREIGN KEY ([VehicleId]) REFERENCES [Vehicles] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [WalletEntries] (
    [Id] uniqueidentifier NOT NULL,
    [WalletId] uniqueidentifier NOT NULL,
    [Type] nvarchar(max) NOT NULL,
    [AmountMinor] bigint NOT NULL,
    [Reference] nvarchar(max) NOT NULL,
    [At] datetime2 NOT NULL,
    [UserId] uniqueidentifier NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_WalletEntries] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_WalletEntries_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]),
    CONSTRAINT [FK_WalletEntries_Wallets_WalletId] FOREIGN KEY ([WalletId]) REFERENCES [Wallets] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [WithdrawalEvents] (
    [Id] uniqueidentifier NOT NULL,
    [WithdrawalId] uniqueidentifier NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [At] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_WithdrawalEvents] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_WithdrawalEvents_Withdrawals_WithdrawalId] FOREIGN KEY ([WithdrawalId]) REFERENCES [Withdrawals] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Bookings] (
    [Id] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [CustomerId] uniqueidentifier NOT NULL,
    [ServiceId] uniqueidentifier NOT NULL,
    [VehicleId] uniqueidentifier NULL,
    [SlotStart] datetime2 NOT NULL,
    [SlotEnd] datetime2 NOT NULL,
    [PriceMinor] bigint NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [Note] nvarchar(max) NULL,
    [RejectReason] nvarchar(max) NULL,
    [CancelReason] nvarchar(max) NULL,
    [CheckedInAt] datetime2 NULL,
    [StartedAt] datetime2 NULL,
    [CompletedAt] datetime2 NULL,
    [RowVersion] rowversion NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Bookings] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Bookings_CenterServices_ServiceId] FOREIGN KEY ([ServiceId]) REFERENCES [CenterServices] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Bookings_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Bookings_Users_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Bookings_Vehicles_VehicleId] FOREIGN KEY ([VehicleId]) REFERENCES [Vehicles] ([Id])
);
GO


CREATE TABLE [Disputes] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [Reason] nvarchar(max) NOT NULL,
    [ProposedResolution] nvarchar(max) NULL,
    [Resolved] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Disputes] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Disputes_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Offers] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [ProviderId] uniqueidentifier NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [ExpiresAt] datetime2 NOT NULL,
    [PriceMinor] bigint NOT NULL,
    [DistanceKm] float NOT NULL,
    [EtaMinutes] int NOT NULL,
    [Score] float NOT NULL,
    [IsP0] bit NOT NULL,
    [CustomerSelected] bit NOT NULL,
    [DeclineReason] nvarchar(max) NULL,
    [RowVersion] rowversion NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Offers] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Offers_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_Offers_Users_ProviderId] FOREIGN KEY ([ProviderId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [Quotes] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [Version] int NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [Diagnosis] nvarchar(max) NULL,
    [CalloutMinor] bigint NOT NULL,
    [LaborMinor] bigint NOT NULL,
    [PartsMinor] bigint NOT NULL,
    [ServiceFeeMinor] bigint NOT NULL,
    [TotalMinor] bigint NOT NULL,
    [ProviderNetMinor] bigint NOT NULL,
    [CreatedBy] uniqueidentifier NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Quotes] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Quotes_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [RequestEvents] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [Note] nvarchar(max) NULL,
    [ActorId] uniqueidentifier NULL,
    [At] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_RequestEvents] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_RequestEvents_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [RequestPhotos] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [FileId] uniqueidentifier NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_RequestPhotos] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_RequestPhotos_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_RequestPhotos_UploadedFiles_FileId] FOREIGN KEY ([FileId]) REFERENCES [UploadedFiles] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [ChatThreads] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NULL,
    [BookingId] uniqueidentifier NULL,
    [CustomerId] uniqueidentifier NOT NULL,
    [CounterpartId] uniqueidentifier NOT NULL,
    [IsReadOnly] bit NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ChatThreads] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_ChatThreads_Bookings_BookingId] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_ChatThreads_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [Invoices] (
    [Id] uniqueidentifier NOT NULL,
    [Number] nvarchar(450) NOT NULL,
    [RequestId] uniqueidentifier NULL,
    [BookingId] uniqueidentifier NULL,
    [CustomerId] uniqueidentifier NOT NULL,
    [SubtotalMinor] bigint NOT NULL,
    [ServiceFeeMinor] bigint NOT NULL,
    [TotalMinor] bigint NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [Method] nvarchar(max) NULL,
    [LinesJson] nvarchar(max) NULL,
    [CustomerCashConfirmed] bit NOT NULL,
    [IssuedAt] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Invoices] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Invoices_Bookings_BookingId] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Invoices_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [Payments] (
    [Id] uniqueidentifier NOT NULL,
    [RequestId] uniqueidentifier NULL,
    [BookingId] uniqueidentifier NULL,
    [PayerId] uniqueidentifier NOT NULL,
    [Method] nvarchar(max) NOT NULL,
    [MethodReference] nvarchar(max) NULL,
    [AmountMinor] bigint NOT NULL,
    [Status] nvarchar(max) NOT NULL,
    [FailureReason] nvarchar(max) NULL,
    [GatewayTransactionId] nvarchar(max) NULL,
    [IdempotencyKey] nvarchar(450) NULL,
    [SettledAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_Payments] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Payments_Bookings_BookingId] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Payments_ServiceRequests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [ServiceRequests] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [WorkOrders] (
    [Id] uniqueidentifier NOT NULL,
    [Code] nvarchar(450) NOT NULL,
    [BookingId] uniqueidentifier NOT NULL,
    [CenterId] uniqueidentifier NOT NULL,
    [BayId] uniqueidentifier NULL,
    [TechnicianId] uniqueidentifier NULL,
    [Status] nvarchar(max) NOT NULL,
    [ChecklistJson] nvarchar(max) NULL,
    [Notes] nvarchar(max) NULL,
    [SupervisorReviewed] bit NOT NULL,
    [StartedAt] datetime2 NULL,
    [ReadyAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_WorkOrders] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_WorkOrders_Bays_BayId] FOREIGN KEY ([BayId]) REFERENCES [Bays] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_WorkOrders_Bookings_BookingId] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_WorkOrders_ServiceCenters_CenterId] FOREIGN KEY ([CenterId]) REFERENCES [ServiceCenters] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_WorkOrders_Technicians_TechnicianId] FOREIGN KEY ([TechnicianId]) REFERENCES [Technicians] ([Id]) ON DELETE NO ACTION
);
GO


CREATE TABLE [QuoteLines] (
    [Id] uniqueidentifier NOT NULL,
    [QuoteId] uniqueidentifier NOT NULL,
    [Name] nvarchar(max) NOT NULL,
    [Quantity] int NOT NULL,
    [UnitPriceMinor] bigint NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_QuoteLines] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_QuoteLines_Quotes_QuoteId] FOREIGN KEY ([QuoteId]) REFERENCES [Quotes] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [ChatMessages] (
    [Id] uniqueidentifier NOT NULL,
    [ThreadId] uniqueidentifier NOT NULL,
    [SenderId] uniqueidentifier NOT NULL,
    [MessageType] nvarchar(max) NOT NULL,
    [Text] nvarchar(max) NULL,
    [Latitude] float NULL,
    [Longitude] float NULL,
    [FileId] uniqueidentifier NULL,
    [ReadAt] datetime2 NULL,
    [SentAt] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_ChatMessages] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_ChatMessages_ChatThreads_ThreadId] FOREIGN KEY ([ThreadId]) REFERENCES [ChatThreads] ([Id]) ON DELETE CASCADE
);
GO


CREATE TABLE [PaymentReviews] (
    [Id] uniqueidentifier NOT NULL,
    [PaymentId] uniqueidentifier NULL,
    [DisputeId] uniqueidentifier NULL,
    [RequestId] uniqueidentifier NOT NULL,
    [CustomerConfirmedMinor] bigint NOT NULL,
    [ProviderCollectedMinor] bigint NOT NULL,
    [RecordedMinor] bigint NOT NULL,
    [AdjustedMinor] bigint NULL,
    [Status] nvarchar(max) NOT NULL,
    [Note] nvarchar(max) NULL,
    [ReviewedBy] uniqueidentifier NULL,
    [ReviewedAt] datetime2 NULL,
    [CreatedAt] datetime2 NOT NULL,
    CONSTRAINT [PK_PaymentReviews] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_PaymentReviews_Disputes_DisputeId] FOREIGN KEY ([DisputeId]) REFERENCES [Disputes] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_PaymentReviews_Payments_PaymentId] FOREIGN KEY ([PaymentId]) REFERENCES [Payments] ([Id]) ON DELETE NO ACTION
);
GO


CREATE INDEX [IX_AccountDeletionRequests_UserId] ON [AccountDeletionRequests] ([UserId]);
GO


CREATE INDEX [IX_BankAccounts_UserId] ON [BankAccounts] ([UserId]);
GO


CREATE UNIQUE INDEX [IX_Banks_Code] ON [Banks] ([Code]);
GO


CREATE INDEX [IX_Bays_CenterId] ON [Bays] ([CenterId]);
GO


CREATE INDEX [IX_Bookings_CenterId] ON [Bookings] ([CenterId]);
GO


CREATE UNIQUE INDEX [IX_Bookings_Code] ON [Bookings] ([Code]);
GO


CREATE INDEX [IX_Bookings_CustomerId] ON [Bookings] ([CustomerId]);
GO


CREATE INDEX [IX_Bookings_ServiceId] ON [Bookings] ([ServiceId]);
GO


CREATE INDEX [IX_Bookings_VehicleId] ON [Bookings] ([VehicleId]);
GO


CREATE UNIQUE INDEX [IX_CancellationReasons_Key] ON [CancellationReasons] ([Key]);
GO


CREATE INDEX [IX_CenterServices_CenterId] ON [CenterServices] ([CenterId]);
GO


CREATE INDEX [IX_ChatMessages_ThreadId] ON [ChatMessages] ([ThreadId]);
GO


CREATE INDEX [IX_ChatThreads_BookingId] ON [ChatThreads] ([BookingId]);
GO


CREATE INDEX [IX_ChatThreads_RequestId] ON [ChatThreads] ([RequestId]);
GO


CREATE INDEX [IX_DeviceTokens_UserId] ON [DeviceTokens] ([UserId]);
GO


CREATE INDEX [IX_Disputes_RequestId] ON [Disputes] ([RequestId]);
GO


CREATE INDEX [IX_EmergencyEvents_UserId] ON [EmergencyEvents] ([UserId]);
GO


CREATE INDEX [IX_FollowUpQuestions_ServiceTypeId] ON [FollowUpQuestions] ([ServiceTypeId]);
GO


CREATE INDEX [IX_Invoices_BookingId] ON [Invoices] ([BookingId]);
GO


CREATE UNIQUE INDEX [IX_Invoices_Number] ON [Invoices] ([Number]);
GO


CREATE INDEX [IX_Invoices_RequestId] ON [Invoices] ([RequestId]);
GO


CREATE UNIQUE INDEX [IX_KycApplications_Code] ON [KycApplications] ([Code]);
GO


CREATE INDEX [IX_KycApplications_UserId] ON [KycApplications] ([UserId]);
GO


CREATE INDEX [IX_KycDocuments_ApplicationId] ON [KycDocuments] ([ApplicationId]);
GO


CREATE INDEX [IX_KycDocuments_FileId] ON [KycDocuments] ([FileId]);
GO


CREATE UNIQUE INDEX [IX_LegalDocuments_Key_Version] ON [LegalDocuments] ([Key], [Version]);
GO


CREATE UNIQUE INDEX [IX_NotificationPreferences_UserId] ON [NotificationPreferences] ([UserId]);
GO


CREATE INDEX [IX_Notifications_UserId] ON [Notifications] ([UserId]);
GO


CREATE INDEX [IX_Offers_ProviderId] ON [Offers] ([ProviderId]);
GO


CREATE UNIQUE INDEX [IX_Offers_RequestId_ProviderId] ON [Offers] ([RequestId], [ProviderId]);
GO


CREATE INDEX [IX_OtpCodes_Target_Purpose_CreatedAt] ON [OtpCodes] ([Target], [Purpose], [CreatedAt]);
GO


CREATE INDEX [IX_PasswordResetTokens_TokenHash] ON [PasswordResetTokens] ([TokenHash]);
GO


CREATE INDEX [IX_PasswordResetTokens_UserId] ON [PasswordResetTokens] ([UserId]);
GO


CREATE INDEX [IX_PaymentMethods_UserId] ON [PaymentMethods] ([UserId]);
GO


CREATE INDEX [IX_PaymentReviews_DisputeId] ON [PaymentReviews] ([DisputeId]);
GO


CREATE INDEX [IX_PaymentReviews_PaymentId] ON [PaymentReviews] ([PaymentId]);
GO


CREATE INDEX [IX_Payments_BookingId] ON [Payments] ([BookingId]);
GO


CREATE UNIQUE INDEX [IX_Payments_IdempotencyKey] ON [Payments] ([IdempotencyKey]) WHERE [IdempotencyKey] IS NOT NULL;
GO


CREATE INDEX [IX_Payments_RequestId] ON [Payments] ([RequestId]);
GO


CREATE UNIQUE INDEX [IX_PlatformSettingsVersions_Version] ON [PlatformSettingsVersions] ([Version]);
GO


CREATE UNIQUE INDEX [IX_ProblemTypes_Key] ON [ProblemTypes] ([Key]);
GO


CREATE UNIQUE INDEX [IX_ProviderProfiles_UserId] ON [ProviderProfiles] ([UserId]);
GO


CREATE INDEX [IX_QuoteLines_QuoteId] ON [QuoteLines] ([QuoteId]);
GO


CREATE UNIQUE INDEX [IX_Quotes_RequestId_Version] ON [Quotes] ([RequestId], [Version]);
GO


CREATE UNIQUE INDEX [IX_RejectReasons_Key] ON [RejectReasons] ([Key]);
GO


CREATE INDEX [IX_RequestEvents_RequestId] ON [RequestEvents] ([RequestId]);
GO


CREATE INDEX [IX_RequestPhotos_FileId] ON [RequestPhotos] ([FileId]);
GO


CREATE INDEX [IX_RequestPhotos_RequestId] ON [RequestPhotos] ([RequestId]);
GO


CREATE UNIQUE INDEX [IX_Reviews_RequestId_AuthorId] ON [Reviews] ([RequestId], [AuthorId]) WHERE [RequestId] IS NOT NULL;
GO


CREATE INDEX [IX_SafetyReportAttachments_SafetyReportId] ON [SafetyReportAttachments] ([SafetyReportId]);
GO


CREATE INDEX [IX_SafetyReports_ReportedUserId] ON [SafetyReports] ([ReportedUserId]);
GO


CREATE INDEX [IX_SafetyReports_ReporterId] ON [SafetyReports] ([ReporterId]);
GO


CREATE UNIQUE INDEX [IX_Sequences_Prefix] ON [Sequences] ([Prefix]);
GO


CREATE INDEX [IX_ServiceCenters_OwnerId] ON [ServiceCenters] ([OwnerId]);
GO


CREATE INDEX [IX_ServiceRequests_AssignedProviderId] ON [ServiceRequests] ([AssignedProviderId]);
GO


CREATE UNIQUE INDEX [IX_ServiceRequests_Code] ON [ServiceRequests] ([Code]);
GO


CREATE INDEX [IX_ServiceRequests_CustomerId] ON [ServiceRequests] ([CustomerId]);
GO


CREATE INDEX [IX_ServiceRequests_Status_CreatedAt] ON [ServiceRequests] ([Status], [CreatedAt]);
GO


CREATE INDEX [IX_ServiceRequests_VehicleId] ON [ServiceRequests] ([VehicleId]);
GO


CREATE UNIQUE INDEX [IX_ServiceTypes_Key] ON [ServiceTypes] ([Key]);
GO


CREATE INDEX [IX_Sessions_RefreshTokenHash] ON [Sessions] ([RefreshTokenHash]);
GO


CREATE INDEX [IX_Sessions_UserId] ON [Sessions] ([UserId]);
GO


CREATE UNIQUE INDEX [IX_SimPaymentTransactions_Reference] ON [SimPaymentTransactions] ([Reference]);
GO


CREATE INDEX [IX_SupportMessages_TicketId] ON [SupportMessages] ([TicketId]);
GO


CREATE UNIQUE INDEX [IX_SupportTickets_Code] ON [SupportTickets] ([Code]);
GO


CREATE INDEX [IX_SupportTickets_UserId] ON [SupportTickets] ([UserId]);
GO


CREATE INDEX [IX_Technicians_CenterId] ON [Technicians] ([CenterId]);
GO


CREATE UNIQUE INDEX [IX_UploadedFiles_StoredName] ON [UploadedFiles] ([StoredName]);
GO


CREATE UNIQUE INDEX [IX_Users_Email] ON [Users] ([Email]);
GO


CREATE UNIQUE INDEX [IX_Users_Phone] ON [Users] ([Phone]) WHERE [Phone] IS NOT NULL;
GO


CREATE UNIQUE INDEX [IX_VehicleMakes_Name] ON [VehicleMakes] ([Name]);
GO


CREATE INDEX [IX_VehicleModels_MakeId] ON [VehicleModels] ([MakeId]);
GO


CREATE UNIQUE INDEX [IX_Vehicles_OwnerId_Plate] ON [Vehicles] ([OwnerId], [Plate]);
GO


CREATE INDEX [IX_WalletEntries_UserId] ON [WalletEntries] ([UserId]);
GO


CREATE INDEX [IX_WalletEntries_WalletId] ON [WalletEntries] ([WalletId]);
GO


CREATE UNIQUE INDEX [IX_Wallets_UserId] ON [Wallets] ([UserId]);
GO


CREATE INDEX [IX_WithdrawalEvents_WithdrawalId] ON [WithdrawalEvents] ([WithdrawalId]);
GO


CREATE INDEX [IX_Withdrawals_BankAccountId] ON [Withdrawals] ([BankAccountId]);
GO


CREATE UNIQUE INDEX [IX_Withdrawals_Code] ON [Withdrawals] ([Code]);
GO


CREATE UNIQUE INDEX [IX_Withdrawals_IdempotencyKey] ON [Withdrawals] ([IdempotencyKey]) WHERE [IdempotencyKey] IS NOT NULL;
GO


CREATE INDEX [IX_Withdrawals_UserId] ON [Withdrawals] ([UserId]);
GO


CREATE INDEX [IX_WorkingHours_CenterId] ON [WorkingHours] ([CenterId]);
GO


CREATE INDEX [IX_WorkOrders_BayId] ON [WorkOrders] ([BayId]);
GO


CREATE INDEX [IX_WorkOrders_BookingId] ON [WorkOrders] ([BookingId]);
GO


CREATE INDEX [IX_WorkOrders_CenterId] ON [WorkOrders] ([CenterId]);
GO


CREATE UNIQUE INDEX [IX_WorkOrders_Code] ON [WorkOrders] ([Code]);
GO


CREATE INDEX [IX_WorkOrders_TechnicianId] ON [WorkOrders] ([TechnicianId]);
GO


