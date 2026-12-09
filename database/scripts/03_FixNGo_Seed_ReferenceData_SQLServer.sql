/* ============================================================================
   FixNGo — Integrated Vehicle Roadside Assistance & Car Care Platform
   DEPI (.NET Full Stack Track) Graduation Project
   Script          : 03_FixNGo_Seed_ReferenceData_SQLServer.sql
   Purpose         : Idempotently seeds bilingual (English / Arabic) reference
                     lookups, Egyptian banks, vehicle catalog, pricing settings,
                     legal documents, FAQs, and human-readable code sequences.
   Prerequisite    : Run 01_FixNGo_Schema_SQLServer.sql first.
   ============================================================================ */

USE [FixNGoDb];
GO

SET NOCOUNT ON;
BEGIN TRANSACTION;

-- 1. Service Types (Roadside Towing & Mobile Mechanic Categories)
IF NOT EXISTS (SELECT 1 FROM [ServiceTypes])
BEGIN
    DECLARE @stFlatbed  UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000001';
    DECLARE @stWheel    UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000002';
    DECLARE @stMechanic UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000003';
    DECLARE @stBattery  UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000004';
    DECLARE @stTire     UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000005';
    DECLARE @stFuel     UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000006';
    DECLARE @stOther    UNIQUEIDENTIFIER = '11111111-1111-4111-8111-000000000007';

    INSERT INTO [ServiceTypes] ([Id], [Key], [NameEn], [NameAr], [Kind], [SortOrder], [CreatedAt]) VALUES
    (@stFlatbed,  N'flatbed_tow', N'Flatbed Tow',          N'نقل مسطّح',         N'Tow',      1, SYSUTCDATETIME()),
    (@stWheel,    N'wheel_lift',  N'Wheel Lift Tow',       N'نقل برفع العجلات',  N'Tow',      2, SYSUTCDATETIME()),
    (@stMechanic, N'mechanic',    N'Mobile Mechanic',      N'ميكانيكا متنقلة',   N'Mechanic', 3, SYSUTCDATETIME()),
    (@stBattery,  N'battery',     N'Battery Replacement',  N'تبديل بطارية',      N'Mechanic', 4, SYSUTCDATETIME()),
    (@stTire,     N'tire',        N'Tire Change',          N'تغيير إطار',        N'Mechanic', 5, SYSUTCDATETIME()),
    (@stFuel,     N'fuel',        N'Fuel Delivery',        N'توصيل وقود',        N'Mechanic', 6, SYSUTCDATETIME()),
    (@stOther,    N'other',       N'Other',                N'أخرى',              N'Mechanic', 7, SYSUTCDATETIME());

    -- 2. Follow-Up Diagnostic & P0 Emergency Escalation Questions
    INSERT INTO [FollowUpQuestions] ([Id], [ServiceTypeId], [Key], [QuestionEn], [QuestionAr], [AnswerType], [ChoicesJson], [EscalatesToP0WhenYes], [SortOrder], [CreatedAt]) VALUES
    (NEWID(), @stMechanic, N'injury',       N'Is anyone injured?',        N'هل هناك أي مصاب؟',      N'boolean', NULL,                                     1, 1, SYSUTCDATETIME()),
    (NEWID(), @stMechanic, N'can_drive',    N'Can the car be driven?',    N'هل يمكن قيادة السيارة؟', N'boolean', NULL,                                     0, 2, SYSUTCDATETIME()),
    (NEWID(), @stFlatbed,  N'accident',     N'Was this an accident?',     N'هل هذا حادث؟',          N'boolean', NULL,                                     1, 1, SYSUTCDATETIME()),
    (NEWID(), @stFlatbed,  N'vehicle_type', N'Vehicle type?',             N'نوع المركبة؟',          N'choice',  N'["sedan","suv","van","motorcycle"]',    0, 2, SYSUTCDATETIME());
END;

-- 3. Common Breakdown Problem Types
IF NOT EXISTS (SELECT 1 FROM [ProblemTypes])
BEGIN
    INSERT INTO [ProblemTypes] ([Id], [Key], [NameEn], [NameAr], [RecommendedServiceKey], [CreatedAt]) VALUES
    (NEWID(), N'engine',       N'Engine won''t start', N'المحرك لا يعمل',  N'mechanic',    SYSUTCDATETIME()),
    (NEWID(), N'battery_dead', N'Dead battery',        N'بطارية ميتة',     N'battery',     SYSUTCDATETIME()),
    (NEWID(), N'flat_tire',    N'Flat tire',           N'إطار مثقوب',      N'tire',        SYSUTCDATETIME()),
    (NEWID(), N'out_of_fuel',  N'Out of fuel',         N'نفد الوقود',      N'fuel',        SYSUTCDATETIME()),
    (NEWID(), N'accident',     N'Accident',            N'حادث',            N'flatbed_tow', SYSUTCDATETIME()),
    (NEWID(), N'other',        N'Other problem',       N'مشكلة أخرى',      N'other',       SYSUTCDATETIME());
END;

-- 4. Cancellation & Rejection Reasons
IF NOT EXISTS (SELECT 1 FROM [CancellationReasons])
BEGIN
    INSERT INTO [CancellationReasons] ([Id], [Key], [LabelEn], [LabelAr], [CreatedAt]) VALUES
    (NEWID(), N'changed_mind', N'Changed my mind',      N'غيّرت رأيي',                  SYSUTCDATETIME()),
    (NEWID(), N'found_help',   N'Found help elsewhere', N'وجدت مساعدة من مكان آخر',     SYSUTCDATETIME()),
    (NEWID(), N'too_long',     N'Wait too long',        N'الانتظار طويل',               SYSUTCDATETIME()),
    (NEWID(), N'other',        N'Other',                N'أخرى',                        SYSUTCDATETIME());
END;

IF NOT EXISTS (SELECT 1 FROM [RejectReasons])
BEGIN
    INSERT INTO [RejectReasons] ([Id], [Key], [LabelEn], [LabelAr], [CreatedAt]) VALUES
    (NEWID(), N'full',        N'Fully booked',        N'الجدول ممتلئ',    SYSUTCDATETIME()),
    (NEWID(), N'unavailable', N'Service unavailable', N'الخدمة غير متاحة', SYSUTCDATETIME()),
    (NEWID(), N'other',       N'Other',               N'أخرى',            SYSUTCDATETIME());
END;

-- 5. Supported Egyptian Banks (for Provider Wallet IBAN Payouts)
IF NOT EXISTS (SELECT 1 FROM [Banks])
BEGIN
    INSERT INTO [Banks] ([Id], [NameEn], [NameAr], [Code], [CreatedAt]) VALUES
    (NEWID(), N'National Bank of Egypt',       N'البنك الأهلي المصري',  N'NBE',  SYSUTCDATETIME()),
    (NEWID(), N'Banque Misr',                  N'بنك مصر',              N'BM',   SYSUTCDATETIME()),
    (NEWID(), N'Commercial International Bank',N'البنك التجاري الدولي', N'CIB',  SYSUTCDATETIME()),
    (NEWID(), N'Bank of Alexandria',           N'بنك الإسكندرية',       N'ALEX', SYSUTCDATETIME()),
    (NEWID(), N'QNB Alahli',                   N'بنك قطر الوطني',       N'QNB',  SYSUTCDATETIME());
END;

-- 6. Vehicle Makes & Models Catalog
IF NOT EXISTS (SELECT 1 FROM [VehicleMakes])
BEGIN
    DECLARE @mkToyota   UNIQUEIDENTIFIER = NEWID();
    DECLARE @mkHyundai  UNIQUEIDENTIFIER = NEWID();
    DECLARE @mkMercedes UNIQUEIDENTIFIER = NEWID();
    DECLARE @mkBmw      UNIQUEIDENTIFIER = NEWID();
    DECLARE @mkNissan   UNIQUEIDENTIFIER = NEWID();

    INSERT INTO [VehicleMakes] ([Id], [Name], [CreatedAt]) VALUES
    (@mkToyota,   N'Toyota',        SYSUTCDATETIME()),
    (@mkHyundai,  N'Hyundai',       SYSUTCDATETIME()),
    (@mkMercedes, N'Mercedes-Benz', SYSUTCDATETIME()),
    (@mkBmw,      N'BMW',           SYSUTCDATETIME()),
    (@mkNissan,   N'Nissan',        SYSUTCDATETIME());

    INSERT INTO [VehicleModels] ([Id], [MakeId], [Name], [CreatedAt]) VALUES
    (NEWID(), @mkToyota,   N'Corolla', SYSUTCDATETIME()),
    (NEWID(), @mkToyota,   N'Camry',   SYSUTCDATETIME()),
    (NEWID(), @mkHyundai,  N'Elantra', SYSUTCDATETIME()),
    (NEWID(), @mkHyundai,  N'Tucson',  SYSUTCDATETIME()),
    (NEWID(), @mkMercedes, N'C200',    SYSUTCDATETIME()),
    (NEWID(), @mkBmw,      N'320i',    SYSUTCDATETIME()),
    (NEWID(), @mkNissan,   N'Sentra',  SYSUTCDATETIME());
END;

-- 7. FAQs & Legal Documents
IF NOT EXISTS (SELECT 1 FROM [Faqs])
BEGIN
    INSERT INTO [Faqs] ([Id], [QuestionEn], [QuestionAr], [AnswerEn], [AnswerAr], [SortOrder], [CreatedAt]) VALUES
    (NEWID(), N'How do I request help?', N'كيف أطلب المساعدة؟', N'Choose a service, confirm your location and a nearby verified provider will be matched.', N'اختر الخدمة، أكّد موقعك وسيتم مطابقتك مع مقدم خدمة موثق قريب.', 1, SYSUTCDATETIME()),
    (NEWID(), N'What payment methods are accepted?', N'ما وسائل الدفع المقبولة؟', N'Cash (with two-party receipt confirmation) and encrypted online payment via Stripe.', N'الدفع نقداً (مع تأكيد الاستلام المزدوج) أو إلكترونياً عبر بوابة Stripe.', 2, SYSUTCDATETIME()),
    (NEWID(), N'How do I become a provider?', N'كيف أصبح مقدم خدمة؟', N'Register as a Mechanic, Tow Captain, or Service Center and submit KYC documents for admin verification.', N'سجّل كميكانيكي أو كابتن ونش أو مركز صيانة وارفع مستندات التحقق للمراجعة.', 3, SYSUTCDATETIME());
END;

IF NOT EXISTS (SELECT 1 FROM [LegalDocuments])
BEGIN
    INSERT INTO [LegalDocuments] ([Id], [Key], [Version], [TitleEn], [TitleAr], [BodyEn], [BodyAr], [UpdatedAt], [CreatedAt]) VALUES
    (NEWID(), N'privacy', 1, N'Privacy Policy',   N'سياسة الخصوصية', N'FixNGo collects only the data needed to deliver roadside assistance. Exact location is shared with a provider only after dispatch.', N'تجمع FixNGo البيانات اللازمة لتقديم المساعدة فقط. يتم مشاركة الموقع الدقيق مع مقدم الخدمة بعد تأكيد الطلب.', SYSUTCDATETIME(), SYSUTCDATETIME()),
    (NEWID(), N'terms',   1, N'Terms of Service', N'شروط الاستخدام', N'By using FixNGo you agree to the platform terms. Verified providers operate under transparent pre-approved quotes.', N'باستخدامك لمنصة FixNGo فإنك توافق على شروط الخدمة والتسعير الشفاف بالمقايسات المعتمدة.', SYSUTCDATETIME(), SYSUTCDATETIME());
END;

-- 8. Default Platform Pricing Snapshot (EGP minor units / piasters)
IF NOT EXISTS (SELECT 1 FROM [PlatformSettingsVersions])
BEGIN
    INSERT INTO [PlatformSettingsVersions] ([Id], [Version], [IsCurrent], [EffectiveAt], [SettingsJson], [CreatedAt]) VALUES
    (NEWID(), 1, 1, SYSUTCDATETIME(), N'{"TowBaseMinor":25000,"TowPerKmMinor":1500,"MechanicBaseMinor":15000,"ServiceFeeMinor":5000,"WithdrawalFeeMinor":1000,"MinWithdrawalMinor":20000}', SYSUTCDATETIME());
END;

-- 9. Atomic Human-Readable Code Sequences
IF NOT EXISTS (SELECT 1 FROM [Sequences])
BEGIN
    INSERT INTO [Sequences] ([Id], [Prefix], [NextValue], [CreatedAt]) VALUES
    (NEWID(), N'FG',  1, SYSUTCDATETIME()),
    (NEWID(), N'MR',  1, SYSUTCDATETIME()),
    (NEWID(), N'BK',  1, SYSUTCDATETIME()),
    (NEWID(), N'WO',  1, SYSUTCDATETIME()),
    (NEWID(), N'KYC', 1, SYSUTCDATETIME()),
    (NEWID(), N'INV', 1, SYSUTCDATETIME()),
    (NEWID(), N'SUP', 1, SYSUTCDATETIME()),
    (NEWID(), N'WD',  1, SYSUTCDATETIME());
END;

COMMIT TRANSACTION;
PRINT 'FixNGo reference data seeded successfully.';
GO
