USE eagle_grill_db;

-- Insertar Categorías
INSERT INTO categories (name, description) VALUES 
('Parrillas', 'Parrillas a carbón, gas y eléctricas'),
('Accesorios', 'Fundas, cepillos y encendedores'),
('Cuchillería', 'Cuchillos profesionales y pecheras');

-- Insertar Clientes
INSERT INTO customers (first_name, last_name, email, phone) VALUES 
('Ana', 'Olguin', 'ana.olguin@email.com', '+56911223344'),
('Carlos', 'Pérez', 'carlos.p@email.com', '+56955667788');

-- Insertar Productos
INSERT INTO products (category_id, name, description, price, stock) VALUES 
(1, 'Parrilla a Carbón Clásica', 'Parrilla ideal para el asado del domingo', 150000.00, 10),
(1, 'Parrilla Premium Inox', 'Acero inoxidable de alta duración', 350000.00, 3),
(3, 'Set de Cuchillos Profesionales', 'Acero al carbono, filo perfecto', 450000.00, 15),
(2, 'Iniciador de Fuego', 'Chimenea de encendido rápido', 15000.00, 20);

-- Insertar Órdenes e Ítems
INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES 
(1, '2026-04-10 14:30:00', 165000.00, 'COMPLETED'),
(2, '2026-05-02 10:15:00', 45000.00, 'COMPLETED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 150000.00),
(1, 4, 1, 15000.00),
(2, 3, 1, 45000.00);