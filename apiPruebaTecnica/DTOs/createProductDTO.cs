using System.ComponentModel.DataAnnotations;

namespace apiPruebaTecnica.DTOs;
public class CreateProductDTO
{   
    [Required, StringLength(100)]
    public required string Name { get; set; }
    public required string Code { get; set; }
    
    public required decimal Price { get; set; }
    public required int Stock { get; set; }
    public int CategoryId { get; set; }
}