-- Crear base de datos de ejemplo para demostración
CREATE DATABASE IF NOT EXISTS demo_db;
USE demo_db;

-- Crear tabla de usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    fecha_registro DATE NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

-- Crear tabla de productos
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    categoria VARCHAR(100)
);

-- Crear tabla de pedidos
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Insertar datos de ejemplo en usuarios
INSERT INTO usuarios (nombre, email, fecha_registro) VALUES
('Juan Pérez', 'juan.perez@email.com', '2023-01-15'),
('María López', 'maria.lopez@email.com', '2023-02-20'),
('Carlos García', 'carlos.garcia@email.com', '2023-03-10'),
('Ana Martínez', 'ana.martinez@email.com', '2023-04-05'),
('Luis Rodríguez', 'luis.rodriguez@email.com', '2023-05-12');

-- Insertar datos de ejemplo en productos
INSERT INTO productos (nombre, descripcion, precio, stock, categoria) VALUES
('Laptop Dell XPS 13', 'Laptop de alta gama con procesador Intel i7', 1299.99, 15, 'Electrónica'),
('Smartphone Samsung Galaxy S23', 'Teléfono móvil con cámara de 50MP', 899.99, 25, 'Electrónica'),
('Teclado mecánico RGB', 'Teclado gaming con retroiluminación RGB', 79.99, 40, 'Accesorios'),
('Mouse inalámbrico Logitech', 'Mouse ergonómico con carga USB-C', 49.99, 60, 'Accesorios'),
('Monitor 4K 27 pulgadas', 'Monitor con resolución 4K y frecuencia de 60Hz', 349.99, 20, 'Electrónica');

-- Insertar datos de ejemplo en pedidos
INSERT INTO pedidos (usuario_id, producto_id, cantidad, fecha_pedido, total) VALUES
(1, 1, 1, '2023-06-01', 1299.99),
(2, 2, 1, '2023-06-02', 899.99),
(3, 3, 2, '2023-06-03', 159.98),
(4, 4, 1, '2023-06-04', 49.99),
(5, 5, 1, '2023-06-05', 349.99),
(1, 3, 1, '2023-06-06', 79.99),
(2, 5, 2, '2023-06-07', 699.98);

-- Consultas de ejemplo

-- 1. Obtener todos los usuarios con sus pedidos
SELECT u.nombre, u.email, p.fecha_pedido, p.total
FROM usuarios u
JOIN pedidos p ON u.id = p.usuario_id
ORDER BY u.nombre;

-- 2. Obtener productos con stock menor a 30
SELECT nombre, precio, stock, categoria
FROM productos
WHERE stock < 30
ORDER BY stock;

-- 3. Obtener el total de ventas por usuario
SELECT u.nombre, COUNT(p.id) as total_pedidos, SUM(p.total) as total_gastado
FROM usuarios u
LEFT JOIN pedidos p ON u.id = p.usuario_id
GROUP BY u.id, u.nombre
ORDER BY total_gastado DESC;

-- 4. Obtener productos más vendidos
SELECT pr.nombre, SUM(p.cantidad) as total_vendido, SUM(p.total) as ingresos_totales
FROM productos pr
JOIN pedidos p ON pr.id = p.producto_id
GROUP BY pr.id, pr.nombre
ORDER BY total_vendido DESC;