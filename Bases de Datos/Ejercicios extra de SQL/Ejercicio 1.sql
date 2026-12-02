-- Ejercicios extra de SQL, parte 1: crear categorias y ajustar productos.
-- Uso: sqlite3 ejercicios_sql.db < "Ejercicio 1.sql"

PRAGMA foreign_keys = ON;

-- Base de partida: el enunciado habla de una tabla products ya existente
-- (con product_name, price y stock_available), asi que se crea aqui con unos datos.
CREATE TABLE "products" (
    "id"              INTEGER PRIMARY KEY AUTOINCREMENT,
    "product_name"    TEXT    NOT NULL,
    "price"           NUMERIC NOT NULL CHECK ("price" >= 0 AND round("price", 2) = "price"),
    "stock_available" INTEGER NOT NULL DEFAULT 0 CHECK ("stock_available" >= 0)
);

-- 2.1 Insertar al menos 10 productos en la tabla products.
INSERT INTO "products" ("product_name", "price", "stock_available") VALUES
    ('Laptop IdeaPad 15',   389999.00,  8),
    ('Mouse inalámbrico',    12500.50, 40),
    ('Teclado mecánico',     54900.00, 15),
    ('Apple iPhone 12',      54900.00, 15),
    ('Cafetera de goteo',    32000.00, 12),
    ('Silla ergonómica',    185000.00,  3),
    ('Resma de papel A4',     4500.00, 120),
    ('Apple MacBook Air',     89900.00, 5),
    ('Monitor 24 pulgadas',  95000.00, 10),
    ('Olla de presión',      78000.00,  5),
    ('Microondas',           120000.00,  7),
    ('Pelota antiestrés',  0, 25),
    ('Auriculares Bluetooth',  8900.00, 25),
    ('Lámpara de escritorio', 15000.00, 18);

-- 2.2 Seleccione todos los productos
SELECT * FROM "products";

-- 2.3 Seleccione todos los productos con precio > 50000
SELECT * FROM "products" WHERE "price" > 50000;

-- 2.4 Seleccione productos cuyo producto_name contenga la palabra "apple"
SELECT * FROM "products" WHERE "product_name" LIKE '%apple%';

-- 2.5 Liste los 5 productos mas caros con ORDER BY price DESC LIMIT 5
SELECT * FROM "products" ORDER BY "price" DESC LIMIT 5;

-- 1.1 Crear la tabla categories.
CREATE TABLE "categories" (
    "id"          INTEGER PRIMARY KEY AUTOINCREMENT,
    "name"        TEXT NOT NULL UNIQUE,
    "description" TEXT
);

-- 1.2 Agregar category_id a products (INTEGER, permite NULL).
--    Se declara como llave foranea hacia categories(id); SQLite lo permite en ADD COLUMN
--    porque el valor por defecto es NULL.
ALTER TABLE "products" ADD COLUMN "category_id" INTEGER REFERENCES "categories" ("id");

-- 1.3 Insertar al menos 3 filas en categories.
INSERT INTO "categories" ("name", "description") VALUES
    ('Electrónica', 'Computadoras, periféricos y dispositivos'),
    ('Hogar',       'Artículos para la casa y la cocina'),
    ('Oficina',     'Mobiliario y suministros de oficina');

-- 1.4 Asignar category_id a algunos productos (los demas quedan en NULL).
UPDATE "products" SET "category_id" = 1 WHERE "product_name" IN ('Laptop IdeaPad 15', 'Mouse inalámbrico', 'Teclado mecánico');
UPDATE "products" SET "category_id" = 2 WHERE "product_name" = 'Cafetera de goteo';
UPDATE "products" SET "category_id" = 3 WHERE "product_name" = 'Silla ergonómica';

-- 1.5 Verificar.
SELECT "id", "product_name", "price", "category_id", "stock_available" FROM "products";
