-- Ejercicio 3: agregar a Invoices el telefono del comprador y el codigo de empleado del cajero.
-- Uso: sqlite3 ejercicios_sql.db < "Ejercicio 3.sql"

-- Telefono como TEXT: puede llevar "+" o ceros iniciales (ej. +506 8888-8888).
ALTER TABLE "Invoices" ADD COLUMN "buyer_phone" TEXT;

-- Codigo de empleado como TEXT: los codigos suelen mezclar letras y numeros (ej. EMP-001).
ALTER TABLE "Invoices" ADD COLUMN "cashier_employee_code" TEXT;
