# Proyecto Final: Sistema de Base de Datos E-commerce (PostgreSQL)

**Autora:** Ornella Martinez  
**Curso:** SQL: de las bases a las mejores prácticas  
**Motor de Base de Datos:** PostgreSQL 17+  

---

## 1. Descripción del Caso de Uso

Este proyecto implementa la arquitectura de persistencia relacional para una **tienda online (E-commerce) de tecnología y periféricos**. El sistema permite gestionar el registro de clientes, el catálogo de productos con control de precios y stock, el historial de órdenes de compra y el desglose detallado de cada pedido, garantizando la integridad referencial y la consistencia de los datos mediante restricciones `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` y `CHECK`.

### Estructura del Modelo Relacional
* **`usuarios`:** Almacena los datos personales, correo electrónico validado y ciudad de los clientes registrados.
* **`productos`:** Contiene el catálogo de artículos disponibles, su categoría, precio unitario y stock actual.
* **`pedidos`:** Registra las compras efectuadas por cada usuario (relación `1:N` con `usuarios`), su fecha, estado y monto total.
* **`detalle_pedidos`:** Tabla intermedia que desglosa los productos, cantidades y precios unitarios incluidos en cada orden (relación `N:M` entre `pedidos` y `productos`).

---

## 2. Contenido del Repositorio

1. **`README.md`:** Documentación técnica del proyecto, preguntas de negocio y guía de ejecución.
2. **`schema.sql`:** Script DDL con la creación de las 4 tablas en orden jerárquico y sus restricciones de integridad.
3. **`data.sql`:** Script DML con la carga inicial de datos de prueba coherentes entre sí.
4. **`queries.sql`:** Script DQL con 5 consultas analíticas avanzadas que resuelven necesidades reales del negocio.

---

## 3. Preguntas de Negocio Resueltas (`queries.sql`)

1. **Detalle consolidado de ventas (`INNER JOIN`):** ¿Cuál es el detalle completo de cada ítem vendido, vinculando el pedido, el cliente, su ciudad, el producto adquirido, la cantidad y el subtotal por línea?
2. **Detección de usuarios sin compras (`LEFT JOIN`):** ¿Qué usuarios registrados en la plataforma aún no han realizado ningún pedido para enviarles una campaña de incentivo de primera compra?
3. **Desempeño comercial por categoría (`GROUP BY` + `COUNT`, `SUM`, `AVG`):** ¿Cuántos pedidos distintos, unidades vendidas, ingresos totales y promedio por línea genera cada categoría de producto?
4. **Segmentación de clientes de alto valor (`CTE` con `WITH`):** ¿Qué clientes poseen un gasto acumulado superior al gasto promedio general de todos los compradores para incorporarlos a un programa VIP?
5. **Ranking de productos más vendidos (`ORDER BY` + `LIMIT`):** ¿Cuáles son los 3 productos más demandados según unidades vendidas e ingresos generados para priorizar la reposición de stock?

---

## 4. Instrucciones de Ejecución

Para desplegar la base de datos desde cero sin errores, crea una base de datos vacía llamada **`ecommerce_final`** y ejecuta los archivos en este orden estricto: **`schema.sql` → `data.sql` → `queries.sql`**.

### Opción A: Ejecución mediante pgAdmin 4 (Interfaz Gráfica)
1. Abre **pgAdmin 4** y conéctate a tu servidor local de PostgreSQL.
2. Haz clic derecho sobre **Databases** > **Create** > **Database...**, escribe `ecommerce_final` y presiona **Save**.
3. Haz clic derecho sobre `ecommerce_final` y selecciona **Query Tool**.
4. Abre o pega el contenido de **`schema.sql`** y presiona **F5** (Execute) para crear las tablas.
5. Repite el proceso con **`data.sql`** (presiona **F5**) para insertar los registros iniciales.
6. Finalmente, ejecuta **`queries.sql`** (presiona **F5**) para visualizar los reportes del negocio.

### Opción B: Ejecución mediante `psql` (Terminal / SQL Shell)
Abre una terminal en la carpeta donde descargaste el repositorio y ejecuta los siguientes comandos:

```bash
# 1. Crear la base de datos limpia
psql -U postgres -c "CREATE DATABASE ecommerce_final;"

# 2. Ejecutar los scripts en orden incremental
psql -U postgres -d ecommerce_final -f schema.sql
psql -U postgres -d ecommerce_final -f data.sql
psql -U postgres -d ecommerce_final -f queries.sql
```
