# Limitantes de SQLite (Ejercicio 2)

El diseño original estaba en MySQL. Al pasarlo a SQLite hubo que adaptar estas cosas:

| Limitante | Solución |
|---|---|
| No existe `ALTER TABLE ... ADD CONSTRAINT` | Declarar las FK dentro del `CREATE TABLE` |
| Las FK no se validan por defecto | `PRAGMA foreign_keys = ON;` en cada conexión |
| No existe `ADD INDEX` | `CREATE INDEX nombre ON tabla (columna);` |
| No existe `AUTO_INCREMENT` | `INTEGER PRIMARY KEY AUTOINCREMENT` (tiene que ser `INTEGER`, no `BIGINT`) |
| No existe `UNSIGNED` | `CHECK (col >= 0)` |
| No existe el tipo `DATE` | `TEXT` en formato `YYYY-MM-DD` + `CHECK (date(col) IS col)` |
| `VARCHAR(255)` no limita el largo | `CHECK (length(col) <= 255)` |
| `DECIMAL(10, 2)` no limita los decimales | `NUMERIC` + `CHECK (round(col, 2) = col)` |

## Para recordar

- **`IS` y no `=` en las fechas:** `date()` devuelve `NULL` si la fecha es inválida, y un `CHECK` que da `NULL` se aprueba. Con `IS`, el `NULL` se rechaza.
- **`NUMERIC` y no `REAL` para dinero:** `REAL` es de punto flotante y puede dar errores de redondeo.
- **No se replicó** el límite de 10 dígitos totales de `DECIMAL(10, 2)`, porque no importa para este ejercicio.

## Archivos

- [Ejercicio 2.sql](Ejercicio%202.sql): crea las tablas.
- [Datos de prueba.sql](Datos%20de%20prueba.sql): inserta datos de ejemplo para comprobar los SELECT del Ejercicio 4.
- `ejercicios_sql.db`: la base generada, con los datos de prueba cargados.

```bash
sqlite3 ejercicios_sql.db < "Ejercicio 2.sql"
sqlite3 ejercicios_sql.db < "Ejercicio 3.sql"
sqlite3 ejercicios_sql.db < "Datos de prueba.sql"
```
