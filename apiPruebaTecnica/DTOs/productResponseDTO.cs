namespace apiPruebaTecnica.DTOs;

public class ProductResponseDTO
{
    public required int Id { get; set; }
    public required string Name { get; set; }
    public required string Code { get; set; }
    public required decimal Price { get; set; }
    public required int Stock { get; set; }
    public required int CategoryId { get; set; }
}