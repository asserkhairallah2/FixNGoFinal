# FixNGo — Database Files, Migrations, SQL Scripts & ERD

This directory contains all database deliverables required for the **DEPI (.NET Full Stack Track)** graduation project review.

---

## Directory Contents

| Path | Description |
|---|---|
| [`erd/FixNGo_ERD.png`](./erd/FixNGo_ERD.png) | High-resolution Entity Relationship Diagram (PNG) grouped by bounded domain modules with PK/FK keys and cardinalities. |
| [`erd/FixNGo_ERD.svg`](./erd/FixNGo_ERD.svg) | Infinite-zoom scalable vector Entity Relationship Diagram (SVG). |
| [`erd/FixNGo_ERD.pdf`](./erd/FixNGo_ERD.pdf) | Printable vector Entity Relationship Diagram (PDF). |
| [`erd/FixNGo_Database_Design.md`](./erd/FixNGo_Database_Design.md) | Complete Database Design specification: GitHub-rendered Mermaid `erDiagram`, architectural conventions, concurrency & audit rules, and a full **60-entity relational data dictionary**. |
| [`scripts/01_FixNGo_Schema_SQLServer.sql`](./scripts/01_FixNGo_Schema_SQLServer.sql) | Complete **Microsoft SQL Server (T-SQL)** DDL schema script generated from EF Core 8 `AppDbContext` (creates `[FixNGoDb]`, all tables, primary keys, foreign keys, unique constraints, and indexes). |
| [`scripts/02_FixNGo_Schema_SQLite.sql`](./scripts/02_FixNGo_Schema_SQLite.sql) | Complete **SQLite 3** DDL schema script (used for zero-config portable local execution & automated integration testing). |
| [`scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql`](./scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql) | Idempotent T-SQL reference seed script (bilingual EN/AR service types, diagnostic questions, Egyptian banks, vehicle makes/models, pricing settings, FAQs, legal docs, and sequences). |
| [`migrations/`](./migrations/) | EF Core 8 `InitialCreate` migration & `AppDbContextModelSnapshot` (mirrored from [`../src/FixNGo.Infrastructure/Migrations/`](../src/FixNGo.Infrastructure/Migrations/)). |

---

## EF Core 8 Persistence Architecture

FixNGo uses **Entity Framework Core 8** inside [`src/FixNGo.Infrastructure`](../src/FixNGo.Infrastructure) with **60 dedicated `IEntityTypeConfiguration<T>` classes** ([`src/FixNGo.Infrastructure/Configurations/`](../src/FixNGo.Infrastructure/Configurations/)) and supports **both** relational engines out of the box:

### Option A — Portable Zero-Config SQLite (Default for Quick Start)
Running `setup.bat` or `start.bat` automatically creates `data/fixngo.db` (WAL mode, `PRAGMA foreign_keys = ON`), applies all schema rules, and seeds bilingual reference lookups via [`ReferenceSeeder.cs`](../src/FixNGo.Infrastructure/ReferenceSeeder.cs).
- To populate **200+ realistic demo users, providers, service centers, requests, bookings, invoices, and reviews** in one click, run:
  ```bat
  dummy-db.bat
  ```

### Option B — Microsoft SQL Server
1. Execute [`scripts/01_FixNGo_Schema_SQLServer.sql`](./scripts/01_FixNGo_Schema_SQLServer.sql) followed by [`scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql`](./scripts/03_FixNGo_Seed_ReferenceData_SQLServer.sql) in **SQL Server Management Studio (SSMS)** or `sqlcmd` — **or** apply the EF Core migration directly:
   ```powershell
   dotnet ef database update --project src/FixNGo.Infrastructure --startup-project src/FixNGo.Web
   ```
2. Configure SQL Server in `appsettings.Development.json` or environment variables:
   ```json
   {
     "Database": {
       "Provider": "SqlServer"
     },
     "ConnectionStrings": {
       "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=FixNGoDb;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True"
     }
   }
   ```
