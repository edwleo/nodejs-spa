-- ============================================
-- BASE DE DATOS: productos_db
-- ============================================

CREATE DATABASE IF NOT EXISTS productos_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE productos_db;

CREATE TABLE IF NOT EXISTS marcas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombremarca VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  idmarca INT NOT NULL,
  nombre VARCHAR(150) NOT NULL,
  precio DECIMAL(10, 2) NOT NULL,
  garantia INT COMMENT 'Meses de garantía',
  descripcion TEXT,
  fechacompra DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_producto_marca
    FOREIGN KEY (idmarca) REFERENCES marcas(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO marcas (nombremarca) VALUES
  ('Samsung'),
  ('Apple'),
  ('LG'),
  ('Sony'),
  ('HP'),
  ('Lenovo'),
  ('Dell'),
  ('Asus');

INSERT INTO productos (idmarca, nombre, precio, garantia, descripcion, fechacompra) VALUES
  (1, 'Galaxy S24 Ultra', 1299.99, 12, 'Smartphone de alta gama con cámara de 200MP y S Pen integrado.', '2024-01-15'),
  (2, 'MacBook Pro M3', 2499.00, 12, 'Laptop profesional con chip M3 Pro, 18GB RAM y 512GB SSD.', '2024-02-10'),
  (3, 'Monitor UltraWide 34"', 599.50, 24, 'Monitor curvo 34 pulgadas 3440x1440 con panel IPS y 144Hz.', '2023-11-20'),
  (4, 'PlayStation 5', 499.99, 12, 'Consola de videojuegos de nueva generación con SSD NVMe.', '2023-12-01'),
  (5, 'Laptop HP Pavilion', 749.00, 12, 'Laptop con procesador Intel Core i7, 16GB RAM y 512GB SSD.', '2024-03-05'),
  (6, 'ThinkPad X1 Carbon', 1599.00, 24, 'Laptop empresarial ultraligera con pantalla OLED 14".', '2024-01-28'),
  (7, 'Dell XPS 15', 1899.99, 12, 'Laptop premium con pantalla OLED 15.6" y RTX 4060.', '2024-02-14'),
  (8, 'ROG Zephyrus G14', 1349.00, 12, 'Laptop gaming con AMD Ryzen 9 y GPU Radeon RX 7600S.', '2024-03-18');