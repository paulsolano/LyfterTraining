-- Ejercicios extra de SQL, parte 3: correcciones de datos en productos.

-- 3.1 Establezca stock_available = 0 donde price <= 0.
UPDATE "products" SET "stock_available" = 0 WHERE "price" <= 0;

-- 3.2 Aumente el price en 100 unidades para todos los productos cuando tienen un stock_available < 10.
UPDATE "products" SET "price" = "price" + 100 WHERE "stock_available" < 10;

-- 3.3 Disminuya el stock_available en 1 para un product_id en específico.
UPDATE "products" SET "stock_available" = "stock_available" - 1 WHERE "id" = 7;

-- 3.4 Verifique con  SELECT * FROM products ORDER BY id ASC LIMIT 10
SELECT * FROM "products" ORDER BY "id" ASC LIMIT 10;