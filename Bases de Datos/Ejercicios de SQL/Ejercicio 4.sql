-- Ejercicio 4: consultas SELECT.

-- 4.1 Obtenga todos los productos almacenados.
SELECT * FROM "Products";

-- 4.2 Obtenga todos los productos que tengan un precio mayor a 50000.
SELECT * FROM "Products" WHERE "price" > 50000;

-- 4.3 Obtenga todas las compras de un mismo producto por id (ejemplo: producto con id 2).
SELECT * FROM "Products Per Invoice" WHERE "product_id" = 2;

-- 4.4 Obtenga todas las compras agrupadas por producto, mostrando el total comprado entre todas las compras.
SELECT
    "product_id",
    SUM("quantity")     AS "total_quantity",
    SUM("total_amount") AS "total_amount"
FROM "Products Per Invoice"
GROUP BY "product_id";

-- 4.5 Obtenga todas las facturas realizadas por el mismo comprador (ejemplo: paul@gmail.com).
SELECT * FROM "Invoices" WHERE "buyer_email" = 'paul@gmail.com';

-- 4.6 Obtenga todas las facturas ordenadas por monto total de forma descendente.
SELECT * FROM "Invoices" ORDER BY "total_amount" DESC;

-- 4.7 Obtenga una sola factura por numero de factura (ejemplo: F-0001).
SELECT * FROM "Invoices" WHERE "invoice_number" = 'F-0001';
