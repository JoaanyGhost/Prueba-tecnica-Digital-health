# Prueba técnica Digital Health

API REST desarrollada con **ASP.NET Core** y **SQL Server**, para gestionar productos y categorías.

## Requisitos

- .NET SDK compatible con el proyecto.
- SQL Server.
- Visual Studio Code, Visual Studio u otro editor.
- Postman o Swagger para probar los endpoints (según la configuración del proyecto).

## Configuración

1. Clona el repositorio:

   ```bash
   git clone https://github.com/JoaanyGhost/Prueba-tecnica-Digital-health.git
   cd Prueba-tecnica-Digital-health
   ```

2. Configura la cadena de conexión a SQL Server en `appsettings.json` o mediante la configuración local de tu entorno. **No publiques credenciales ni secretos.**

3. Desde la carpeta del proyecto, aplica las migraciones de Entity Framework Core para crear la base de datos y las tablas, si el proyecto cuenta con migraciones:

   ```bash
   dotnet ef database update
   ```

4. Ejecuta la API:

   ```bash
   dotnet run
   ```

## Datos de prueba

Puedes poblar las tablas `category` y `Products` con datos de prueba usando los siguientes scripts SQL. **No se especifican valores para `Id`, porque las columnas están configuradas como `IDENTITY` y SQL Server las genera automáticamente.**

### Insertar categorías

```sql
INSERT INTO category (Name, Description)
VALUES
('Tecnología', 'Equipos y dispositivos tecnológicos'),
('Accesorios', 'Accesorios para computadores y dispositivos'),
('Periféricos', 'Dispositivos de entrada y salida'),
('Almacenamiento', 'Dispositivos para guardar información'),
('Mobiliario', 'Muebles y elementos para oficina');
```

### Insertar productos asociados a su categoría

Las subconsultas obtienen el `CategoryId` a partir del nombre de la categoría, por lo que no es necesario asumir que los IDs sean consecutivos. Cada nombre de categoría debe existir una sola vez.

```sql
INSERT INTO Products (Name, code, Price, stock, CategoryId)
VALUES
-- Tecnología
('Laptop Lenovo ThinkPad', 'TEC-001', 3200000, 15, (SELECT Id FROM category WHERE Name = 'Tecnología')),
('Monitor Samsung 27', 'TEC-002', 950000, 20, (SELECT Id FROM category WHERE Name = 'Tecnología')),
('Tablet Samsung Galaxy', 'TEC-003', 1250000, 12, (SELECT Id FROM category WHERE Name = 'Tecnología')),
('Smartphone Xiaomi Redmi', 'TEC-004', 1100000, 18, (SELECT Id FROM category WHERE Name = 'Tecnología')),
('Proyector Epson', 'TEC-005', 2100000, 7, (SELECT Id FROM category WHERE Name = 'Tecnología')),

-- Accesorios
('Base refrigerante', 'ACC-001', 85000, 30, (SELECT Id FROM category WHERE Name = 'Accesorios')),
('Hub USB-C', 'ACC-002', 120000, 25, (SELECT Id FROM category WHERE Name = 'Accesorios')),
('Cargador universal', 'ACC-003', 65000, 40, (SELECT Id FROM category WHERE Name = 'Accesorios')),
('Soporte para portátil', 'ACC-004', 95000, 22, (SELECT Id FROM category WHERE Name = 'Accesorios')),
('Cable HDMI 2 metros', 'ACC-005', 35000, 50, (SELECT Id FROM category WHERE Name = 'Accesorios')),

-- Periféricos
('Teclado mecánico RGB', 'PER-001', 180000, 20, (SELECT Id FROM category WHERE Name = 'Periféricos')),
('Mouse Logitech', 'PER-002', 95000, 35, (SELECT Id FROM category WHERE Name = 'Periféricos')),
('Audífonos Bluetooth', 'PER-003', 145000, 28, (SELECT Id FROM category WHERE Name = 'Periféricos')),
('Webcam Full HD', 'PER-004', 110000, 16, (SELECT Id FROM category WHERE Name = 'Periféricos')),
('Parlante Bluetooth', 'PER-005', 135000, 14, (SELECT Id FROM category WHERE Name = 'Periféricos')),

-- Almacenamiento
('SSD Kingston 1TB', 'ALM-001', 280000, 18, (SELECT Id FROM category WHERE Name = 'Almacenamiento')),
('Disco externo 2TB', 'ALM-002', 350000, 10, (SELECT Id FROM category WHERE Name = 'Almacenamiento')),
('Memoria USB 64GB', 'ALM-003', 35000, 60, (SELECT Id FROM category WHERE Name = 'Almacenamiento')),
('MicroSD 128GB', 'ALM-004', 55000, 45, (SELECT Id FROM category WHERE Name = 'Almacenamiento')),
('SSD NVMe 2TB', 'ALM-005', 520000, 9, (SELECT Id FROM category WHERE Name = 'Almacenamiento')),

-- Mobiliario
('Silla ergonómica', 'MOB-001', 780000, 8, (SELECT Id FROM category WHERE Name = 'Mobiliario')),
('Escritorio oficina', 'MOB-002', 550000, 6, (SELECT Id FROM category WHERE Name = 'Mobiliario')),
('Soporte monitor', 'MOB-003', 120000, 15, (SELECT Id FROM category WHERE Name = 'Mobiliario')),
('Archivador metálico', 'MOB-004', 420000, 5, (SELECT Id FROM category WHERE Name = 'Mobiliario')),
('Mesa de reuniones', 'MOB-005', 1200000, 3, (SELECT Id FROM category WHERE Name = 'Mobiliario'));
```

## Verificar los datos

```sql
SELECT
    p.Id,
    p.Name,
    p.code,
    p.Price,
    p.stock,
    c.Name AS Category
FROM Products p
INNER JOIN category c ON p.CategoryId = c.Id;
```

## Ejecutar el proyecto

Desde la carpeta que contiene el archivo `.csproj`:

```bash
dotnet restore
dotnet build
dotnet run
```

Consulta Swagger o prueba los endpoints con Postman si están habilitados en el entorno.

## Notas

- Los nombres de tablas y columnas de los scripts deben coincidir con los configurados en el proyecto.
- Si ya existen categorías con esos nombres, evita ejecutar nuevamente el script de categorías para no duplicarlas.
- Configura la conexión a tu instancia de SQL Server antes de aplicar migraciones o ejecutar la API.
