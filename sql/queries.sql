USE eagle_grill_db;

-- 1. Búsqueda de productos por nombre y por categoría
SELECT p.name AS Producto, c.name AS Categoria, p.price, p.stock
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE p.name LIKE '%Parrilla%' OR c.name = 'Accesorios';

-- 2. Top N productos por ventas (cantidad)
SELECT p.name, SUM(oi.quantity) as total_vendido
FROM order_items oi
JOIN products p ON oi.product_id = p.id
GROUP BY p.id
ORDER BY total_vendido DESC
LIMIT 5;

-- 3. Stock bajo (umbral configurable, ej: menor a 5)
SELECT name, stock 
FROM products 
WHERE stock < 5;

-- 4. Ticket promedio en rango de fechas
SELECT AVG(total_amount) AS ticket_promedio
FROM orders
WHERE order_date BETWEEN '2026-04-01' AND '2026-05-31';

-- 5. Clientes frecuentes (1 o más órdenes para este ejemplo)
SELECT c.first_name, c.last_name, COUNT(o.id) as total_ordenes
FROM customers c
JOIN orders o ON c.id = o.id
GROUP BY c.id
HAVING COUNT(o.id) >= 1;

-- =================================================================
-- 6. TRANSACCIÓN: Crear orden, insertar ítems y descontar stock
-- =================================================================
START TRANSACTION;

-- Paso A: Crear la orden vacía (Para el cliente 1)
INSERT INTO orders (customer_id, total_amount, status) 
VALUES (1, 0, 'PENDING');
SET @order_id = LAST_INSERT_ID(); -- Guarda el ID de la orden generada

-- Paso B: Insertar un ítem (Comprando 1 'Iniciador de Fuego' - ID 4)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) 
VALUES (@order_id, 4, 2, 15000.00);

-- Paso C: Descontar el stock del producto
UPDATE products 
SET stock = stock - 2 
WHERE id = 4;

-- Paso D: Recalcular el total de la orden
UPDATE orders 
SET total_amount = (SELECT SUM(quantity * unit_price) FROM order_items WHERE order_id = @order_id)
WHERE id = @order_id;

-- Si todo salió bien hasta aquí:
COMMIT;
-- Si hubo algún error (ej. falta de stock), ejecutaríamos: ROLLBACK;