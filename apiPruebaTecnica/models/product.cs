using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace apiPruebaTecnica.Models;

public class Product
{
    public int Id { get; set; }
    public required string Name { get; set; }
    public required string Code { get; set; }
    public required decimal Price { get; set; }
    public required int Stock { get; set; }
    public int CategoryId { get; set; }

    [ValidateNever]
    public Category Category { get; set; } = null!;
}


