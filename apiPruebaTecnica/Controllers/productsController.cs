using System.Formats.Asn1;
using apiPruebaTecnica.Data;
using apiPruebaTecnica.DTOs;
using apiPruebaTecnica.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace apiPruebaTecnica.Controllers;

[ApiController]
[Route("api/[controller]")]
public class ProductsController : ControllerBase
{
    
    private readonly AppDbContext _context;

    public ProductsController(AppDbContext context)
    {
        _context = context;
    }

    [HttpGet]
    public async Task<ActionResult<List<ProductResponseDTO>>> GetProducts()
    {

        var products = await _context.Products.AsNoTracking().ToListAsync();
        var productsDTO = products.Select(p => new ProductResponseDTO
        {
            Id = p.Id,
            Name = p.Name,
            Code = p.Code,
            CategoryId = p.CategoryId,
            Price = p.Price,
            Stock = p.Stock
            
        }).ToList();
        return Ok(productsDTO);
    }

    [HttpPost]
    public async Task<ActionResult<ProductResponseDTO>> CreateProduct([FromBody] CreateProductDTO productDTO)
    {
        bool existsCategory = await _context.Categories
        .AsNoTracking()
        .AnyAsync(c => c.Id == productDTO.CategoryId);
        if (!existsCategory)
        {
            return BadRequest("Invalid category ID.");
        }

        var newProduct = new Product
        {
            Name = productDTO.Name,
            Code = productDTO.Code,
            Price = productDTO.Price,
            Stock = productDTO.Stock,
            CategoryId = productDTO.CategoryId
        };

        _context.Products.Add(newProduct);
        await _context.SaveChangesAsync();


        return CreatedAtAction(
            nameof(GetProducts), 
            new { id = newProduct.Id }, new ProductResponseDTO
            {
                Id = newProduct.Id,
                Name = newProduct.Name,
                Code = newProduct.Code,
                Price = newProduct.Price,
                Stock = newProduct.Stock,
                CategoryId = newProduct.CategoryId
            }
        );
    }
}