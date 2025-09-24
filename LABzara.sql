USE zarabusiness;
SELECT * FROM Tiendas;
 
-- 1. Seleccionar todos los clientes
SELECT * FROM Clientes;
 
-- 2. Seleccionar todos los empleados
SELECT * FROM Empleados;
 
-- 3. Seleccionar todas las tiendas
SELECT * FROM Tiendas;
 
-- 4. Seleccionar todas las prendas
SELECT * FROM Prendas;
 
-- 5. Clientes cuyo nombre empieza con "L"
SELECT * FROM Clientes
WHERE nombre_cliente LIKE 'L%';
 
-- 6. Contar clientes
SELECT COUNT(*) FROM Clientes;
 
-- 7. Compras después del 1 de mayo de 2023
SELECT * FROM Compras
WHERE fecha_compra > '2023-05-01';
 
-- 8. Actualizar correo de un cliente
UPDATE Clientes
SET email_cliente = 'nuevo.email@email.com'
WHERE id_cliente = 1;
 
-- 9. Eliminar cliente por ID
DELETE FROM Compras
WHERE id_cliente=5;
DELETE FROM Clientes
WHERE id_cliente = 5;
 
-- 10. Prendas de color Negro
SELECT * FROM Prendas
WHERE color = 'Negro';
 
-- 11. Tiendas en Madrid
SELECT * FROM Tiendas
WHERE ciudad = 'Madrid';
 
-- 12. Contar prendas con precio > 50
SELECT COUNT(*) FROM Prendas
WHERE precio > 50;
 
-- 13. Empleados que trabajan en tienda ID 1
SELECT * FROM Empleados
WHERE tienda_id = 1;
 
-- 14. Clientes con nombre que contiene "Andrés"
SELECT * FROM Clientes
WHERE nombre_cliente LIKE '%Andrés%';
 
-- 15. Compras del cliente con ID 2
SELECT * FROM Compras
WHERE id_cliente = 2;
 
-- 16. Eliminar compras con monto < 30
DELETE FROM Compras
WHERE monto_total < 30;
 
-- 17. Prendas con precio entre 20 y 40
SELECT * FROM Prendas
WHERE precio BETWEEN 20 AND 40;
 
-- 18. Empleados cuyo nombre contiene "a"
SELECT * FROM Empleados
WHERE nombre_empleado LIKE '%a%';
 
-- 19. Las 5 prendas más caras
SELECT * FROM Prendas
ORDER BY precio DESC
LIMIT 5;
 
-- 20. Compras de un cliente con monto > 75
SELECT * FROM Compras
WHERE monto_total > 75;
 
-- 21. Prendas talla M
SELECT * FROM Prendas
WHERE talla = 'M';
 
-- 22. Actualizar talla de una prenda por ID
UPDATE Prendas
SET talla = 'XL'
WHERE id_prenda = 1;
 
-- 23. Empleados contratados después del 1 enero 2022
SELECT * FROM Empleados
WHERE fecha_contratacion > '2022-01-01';
 
-- 24. Tiendas en Barcelona
SELECT * FROM Tiendas
WHERE ciudad = 'Barcelona';
 
-- 25. Eliminar un empleado por ID
DELETE FROM Empleados
WHERE id_empleado = 3;
 
-- 26. Compras antes del 1 julio 2023
SELECT * FROM Compras
WHERE fecha_compra < '2023-07-01';
 
-- 27. Prendas cuyo nombre termina en "eta"
SELECT * FROM Prendas
WHERE tipo_prenda LIKE '%eta';
 
-- 28. Clientes cuyo email no es hotmail
SELECT * FROM Clientes
WHERE email_cliente NOT LIKE '%hotmail%';
 
-- 29. Compras en septiembre 2023
SELECT COUNT(*) FROM Compras
WHERE fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';
 
-- 30. Actualizar dirección de una tienda
UPDATE Tiendas
SET direccion = 'Nueva Dirección 123'
WHERE id_tienda = 2;
 
-- 31. Prendas que son camisetas
SELECT * FROM Prendas
WHERE tipo_prenda = 'Camiseta';
 
-- 32. Eliminar prendas con precio < 20
DELETE FROM Prendas
WHERE precio < 20;
 
-- 33. Todas las tiendas ordenadas por ciudad
SELECT * FROM Tiendas
ORDER BY ciudad;
 
-- 34. Empleados que sean vendedores
SELECT * FROM Empleados
WHERE puesto = 'Vendedor';
 
-- 35. Contar prendas de color blanco
SELECT COUNT(*) FROM Prendas
WHERE color = 'Blanco';
 
-- 36. Clientes con nombres de más de 10 caracteres
SELECT * FROM Clientes
WHERE CHAR_LENGTH(nombre_cliente) > 10;
 
-- 37. Compras con monto entre 50 y 100
SELECT * FROM Compras
WHERE monto_total BETWEEN 50 AND 100;
 
-- 38. Las 3 compras más recientes
SELECT * FROM Compras
ORDER BY fecha_compra DESC
LIMIT 3;
 
-- 39. NO EXISTE LA COLUMNA CURSOS EN LA BASE DE DATOS
 
-- 40. Agrupar prendas por color y contar
SELECT color, COUNT(*) AS total
FROM Prendas
GROUP BY color;
 
-- 41. Insertar 2 tiendas más en Madrid
INSERT INTO Tiendas (nombre_tienda, direccion, ciudad, pais)
VALUES ('Zara Serrano', 'Calle Serrano, 50', 'Madrid', 'España'),
       ('Zara Castellana', 'Paseo de la Castellana, 100', 'Madrid', 'España');