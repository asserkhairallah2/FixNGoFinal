using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;

namespace FixNGo.Infrastructure.Persistence;

/// <summary>
/// Design-time factory enabling `dotnet ef migrations` and `dotnet ef database update`
/// against SQL Server (default for graduation evaluation) or SQLite (`-- --provider Sqlite`).
/// </summary>
public sealed class DesignTimeDbContextFactory : IDesignTimeDbContextFactory<AppDbContext>
{
    public AppDbContext CreateDbContext(string[] args)
    {
        var useSqlite = args.Any(a => string.Equals(a, "Sqlite", StringComparison.OrdinalIgnoreCase));
        var builder = new DbContextOptionsBuilder<AppDbContext>();

        if (useSqlite)
        {
            builder.UseSqlite("Data Source=fixngo.db",
                o => o.MigrationsAssembly(typeof(AppDbContext).Assembly.FullName));
        }
        else
        {
            var conn = Environment.GetEnvironmentVariable("FIXNGO_SQLSERVER_CONNECTION")
                ?? "Server=(localdb)\\MSSQLLocalDB;Database=FixNGoDb;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True";
            builder.UseSqlServer(conn,
                o => o.MigrationsAssembly(typeof(AppDbContext).Assembly.FullName));
        }

        return new AppDbContext(builder.Options);
    }
}
