-- Datos de prueba para verificar los SELECT del Ejercicio 4.
-- Orden: Ejercicio 2.sql -> Ejercicio 3.sql -> Datos de prueba.sql
-- Uso: sqlite3 ejercicios_sql.db < "Datos de prueba.sql"

PRAGMA foreign_keys = ON;

-- Productos (precios en colones; unos mayores y otros menores a 50000; uno sin stock)
INSERT INTO "Products" ("code", "name", "price", "entry_date", "brand", "stock_available") VALUES
    ('P001', 'Laptop IdeaPad 15',      389999.00, '2026-01-15', 'Lenovo',   8),
    ('P002', 'Mouse inalámbrico',       12500.50, '2026-02-03', 'Logitech', 40),
    ('P003', 'Teclado mecánico',        54900.00, '2026-02-20', 'Redragon', 15),
    ('P004', 'Monitor 24 pulgadas',    129990.00, '2026-03-10', 'Samsung',   6),
    ('P005', 'Cable HDMI 2m',            4500.00, '2026-03-12', 'Genérico', 120),
    ('P006', 'Audífonos Bluetooth',     49999.99, '2026-04-05', 'Sony',     22),
    ('P007', 'Memoria USB 64GB',         7800.00, '2026-05-18', 'Kingston',  0),
    ('P008', 'Silla ergonómica',       185000.00, '2026-06-01', 'Ergomax',   3);

-- Facturas (Ana y Luis compran más de una vez; Carla no dejó teléfono)
INSERT INTO "Invoices" ("invoice_number", "purchase_date", "buyer_email", "total_amount", "buyer_phone", "cashier_employee_code") VALUES
    ('F-0001', '2026-06-10', 'ana.mora@correo.com',      415000.00, '+506 8811-2233', 'EMP-001'),
    ('F-0002', '2026-06-15', 'luis.vargas@correo.com',    68400.00, '+506 8722-4455', 'EMP-002'),
    ('F-0003', '2026-07-02', 'ana.mora@correo.com',      264480.00, '+506 8811-2233', 'EMP-002'),
    ('F-0004', '2026-07-20', 'carla.jimenez@correo.com',  51500.50, NULL,             'EMP-001'),
    ('F-0005', '2026-08-08', 'luis.vargas@correo.com',    87501.49, '+506 8722-4455', 'EMP-003'),
    ('F-0006', '2026-09-14', 'diego.rojas@correo.com',   185000.00, '+506 8600-1122', 'EMP-003'),
    ('F-0007', '2026-10-01', 'ana.mora@correo.com',      112500.48, '+506 8811-2233', 'EMP-001'),
    ('F-0008', '2026-11-20', 'paul@gmail.com',            63900.00, '+506 8555-6677', 'EMP-002'),
    ('F-0009', '2026-11-28', 'paul@gmail.com',            15600.00, '+506 8555-6677', 'EMP-003');

-- Lineas de factura (el mouse P002 y el cable P005 se compran en varias facturas)
INSERT INTO "Products Per Invoice" ("quantity", "total_amount", "invoice_id", "product_id") VALUES
    (1, 389999.00, 1, 1),
    (2,  25001.00, 1, 2),
    (1,  54900.00, 2, 3),
    (3,  13500.00, 2, 5),
    (2, 259980.00, 3, 4),
    (1,   4500.00, 3, 5),
    (1,  12500.50, 4, 2),
    (5,  39000.00, 4, 7),
    (1,  49999.99, 5, 6),
    (3,  37501.50, 5, 2),
    (1, 185000.00, 6, 8),
    (1,  12500.50, 7, 2),
    (2,  99999.98, 7, 6),
    (1,  54900.00, 8, 3),
    (2,   9000.00, 8, 5),
    (2,  15600.00, 9, 7);

-- Carritos
INSERT INTO "Shopping Cart" ("buyer_email") VALUES
    ('carla.jimenez@correo.com'),
    ('diego.rojas@correo.com'),
    ('ana.mora@correo.com'),
    ('paul@gmail.com');

INSERT INTO "Products Per Cart" ("cart_id", "product_id", "quantity") VALUES
    (1, 4, 1),
    (1, 5, 2),
    (2, 3, 1),
    (3, 7, 4),
    (3, 2, 1),
    (4, 1, 1),
    (4, 6, 1);
