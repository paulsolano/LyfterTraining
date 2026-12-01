-- Ejercicio 2: replica de las tablas de "Ejercicios de bases de datos" en SQLite.
-- Uso: sqlite3 ejercicios_sql.db < "Ejercicio 2.sql"
-- Las limitantes de SQLite frente al diseno original y sus soluciones estan en README.md.

PRAGMA foreign_keys = ON;

CREATE TABLE "Products" (
    "id"              INTEGER PRIMARY KEY AUTOINCREMENT,
    "code"            TEXT    NOT NULL CHECK (length("code") <= 255),
    "name"            TEXT    NOT NULL CHECK (length("name") <= 255),
    "price"           NUMERIC NOT NULL CHECK ("price" >= 0 AND round("price", 2) = "price"),
    "entry_date"      TEXT    NOT NULL CHECK (date("entry_date") IS "entry_date"),
    "brand"           TEXT    NOT NULL CHECK (length("brand") <= 255),
    "stock_available" INTEGER NOT NULL DEFAULT 0 CHECK ("stock_available" >= 0)
);
CREATE INDEX "products_code_index" ON "Products" ("code");

CREATE TABLE "Invoices" (
    "id"             INTEGER PRIMARY KEY AUTOINCREMENT,
    "invoice_number" TEXT    NOT NULL CHECK (length("invoice_number") <= 255),
    "purchase_date"  TEXT    NOT NULL CHECK (date("purchase_date") IS "purchase_date"),
    "buyer_email"    TEXT    NOT NULL CHECK (length("buyer_email") <= 255),
    "total_amount"   NUMERIC NOT NULL CHECK ("total_amount" >= 0 AND round("total_amount", 2) = "total_amount")
);
CREATE INDEX "invoices_invoice_number_index" ON "Invoices" ("invoice_number");

CREATE TABLE "Shopping Cart" (
    "id"          INTEGER PRIMARY KEY AUTOINCREMENT,
    "buyer_email" TEXT    NOT NULL CHECK (length("buyer_email") <= 255)
);
CREATE INDEX "shopping_cart_buyer_email_index" ON "Shopping Cart" ("buyer_email");

CREATE TABLE "Products Per Invoice" (
    "id"           INTEGER PRIMARY KEY AUTOINCREMENT,
    "quantity"     INTEGER NOT NULL DEFAULT 1 CHECK ("quantity" >= 1),
    "total_amount" NUMERIC NOT NULL CHECK ("total_amount" >= 0 AND round("total_amount", 2) = "total_amount"),
    "invoice_id"   INTEGER NOT NULL,
    "product_id"   INTEGER NOT NULL,
    CONSTRAINT "products_per_invoice_invoice_id_foreign"
        FOREIGN KEY ("invoice_id") REFERENCES "Invoices" ("id"),
    CONSTRAINT "products_per_invoice_product_id_foreign"
        FOREIGN KEY ("product_id") REFERENCES "Products" ("id")
);
CREATE INDEX "products_per_invoice_invoice_id_index" ON "Products Per Invoice" ("invoice_id");
CREATE INDEX "products_per_invoice_product_id_index" ON "Products Per Invoice" ("product_id");

CREATE TABLE "Products Per Cart" (
    "id"         INTEGER PRIMARY KEY AUTOINCREMENT,
    "cart_id"    INTEGER NOT NULL,
    "product_id" INTEGER NOT NULL,
    "quantity"   INTEGER NOT NULL DEFAULT 1 CHECK ("quantity" >= 1),
    CONSTRAINT "products_per_cart_cart_id_foreign"
        FOREIGN KEY ("cart_id") REFERENCES "Shopping Cart" ("id"),
    CONSTRAINT "products_per_cart_product_id_foreign"
        FOREIGN KEY ("product_id") REFERENCES "Products" ("id")
);
CREATE INDEX "products_per_cart_cart_id_index" ON "Products Per Cart" ("cart_id");
CREATE INDEX "products_per_cart_product_id_index" ON "Products Per Cart" ("product_id");
