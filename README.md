# 🦅 Eagle Grill - Base de Datos E-commerce (Módulo 3)

## 📝 Descripción del Proyecto
Este proyecto consiste en el diseño e implementación del modelo de datos para el frontend de **Eagle Grill**. [cite_start]Se ha desarrollado un diagrama Entidad-Relación (ER), el esquema relacional con restricciones de integridad, datos de prueba y un set de consultas para el análisis del negocio [cite: 49-51].

## 🔗 Repositorio GitHub
* [cite_start]**Enlace:** [https://github.com/novobit-cl/ecommerce-db-m3](https://github.com/novobit-cl/ecommerce-db-m3) [cite: 98]

---

## 📊 Modelo de Datos (Diagrama ER)
[cite_start]El modelo incluye entidades clave como clientes, categorías, productos y órdenes, asegurando la integridad referencial mediante claves foráneas (FK) [cite: 59-61].

[cite_start]![Diagrama ER](./docs/er.png) [cite: 96, 103]

---

## 📂 Estructura del Proyecto
[cite_start]El proyecto sigue la estructura técnica solicitada para una mejor organización[cite: 93, 94]:
* [cite_start]`/sql/schema.sql`: Definición de tablas y restricciones (DDL)[cite: 87].
* [cite_start]`/sql/seed.sql`: Carga de datos iniciales para pruebas[cite: 88].
* [cite_start]`/sql/queries.sql`: 25 consultas de negocio y transacción demostrativa[cite: 89].
* [cite_start]`/docs/`: Diagrama ER y capturas de evidencia[cite: 96].

---

## 🚀 Evidencias de Funcionamiento (KPIs)
[cite_start]A continuación, se presentan los resultados obtenidos al ejecutar las consultas clave en el servidor MySQL[cite: 104]:

### 1. Reporte de Stock Bajo (Umbral < 5)
[cite_start]Permite identificar productos críticos para reposición[cite: 73].
![Stock Bajo](./docs/stock_bajo.png)

### 2. Top 5 Productos Más Vendidos
[cite_start]Análisis de preferencia de los clientes de Eagle Grill[cite: 70].
![Top Ventas](./docs/top_ventas.png)

### 3. Ticket Promedio de Venta
[cite_start]Cálculo del monto promedio por transacción en la tienda[cite: 72].
![Ticket Promedio](./docs/ticket_promedio.png)

### 4. Transacción Demostrativa
[cite_start]Evidencia de la creación de una orden, inserción de ítems y actualización de stock en una sola operación atómica[cite: 78, 80].
![Transacción](./docs/evidencia_transaccion.png)

---

## 🛠️ Instrucciones de Instalación
1. Clonar el repositorio.
2. Ejecutar `sql/schema.sql` en su gestor de base de datos (MySQL).
3. Ejecutar `sql/seed.sql` para poblar las tablas.
4. Las consultas de análisis están disponibles en `sql/queries.sql`.