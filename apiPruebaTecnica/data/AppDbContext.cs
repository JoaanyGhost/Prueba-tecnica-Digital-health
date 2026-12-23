
namespace apiPruebaTecnica.Data;

using Microsoft.EntityFrameworkCore;
using apiPruebaTecnica.Models;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Product> Products { get; set; }
    public DbSet<Category> Categories { get; set; }


    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Product>().Property(p => p.Id).HasPrecision(18, 0);
        modelBuilder.Entity<Category>().ToTable("category").Property(c => c.Id).HasPrecision(18, 0);
    }
}