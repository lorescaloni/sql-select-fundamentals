-- Consulta 1: Exploración general de la tabla sales
-- NOTA: SELECT * es útil para explorar la estructura de una tabla pequeña en fase de desarrollo o testing.
-- No se debe usar en producción ni en scripts automatizados por temas de rendimiento y seguridad.
SELECT * 
FROM sales;


-- Consulta 2: Selección de columnas específicas para finanzas
-- Se seleccionan únicamente los identificadores y el monto total requeridos por el equipo.
SELECT 
    customer_id,
    product_id,
    total_amount
FROM sales;


-- Consulta 3: Selección con alias en español para stakeholders
-- Se renombran las columnas usando 'AS' en formato snake_case para hacer el reporte amigable para el usuario final.
SELECT 
    order_date AS fecha_pedido,
    product_name AS nombre_producto,
    quantity AS cantidad_unidades
FROM sales;
