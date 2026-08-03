1. ¿Por qué es mala práctica usar `SELECT *` en producción?

Usar `SELECT *` en entornos de producción o en reportes automatizados trae varias desventajas:

1- Trae todas las columnas de la tabla, consume más memoria de la base de datos y genera una transferencia inútil de datos a través de la red.
2. Mantenibilidad y fragilidad del código: Si la estructura de la base de datos cambia (por ejemplo, si se agregan, eliminan o reordenan columnas), las aplicaciones, vistas o dashboards conectados que dependan del orden implícito de `SELECT *` pueden romper su funcionamiento.
3.Seguridad y privacidad: Traer la tabla completa puede exponer datos sensibles (como datos personales o de auditoría) a usuarios o componentes que no necesitan acceder a esa información.

2. ¿Por qué son importantes los alias (`AS`) para un stakeholder no técnico?

Los alias son fundamentales para tender un puente entre la estructura interna de la base de datos y el lenguaje de negocio de las personas que toman decisiones.

Ejemplo concreto:
**Sin alias:** Si generamos un reporte con `order_date`, `product_name` y `quantity`, una persona de finanzas puede confundirse con los nombres en inglés o con terminología técnica previa.
**Con alias:** Al proyectar `order_date AS fecha_pedido`, `product_name AS nombre_producto` y `quantity AS cantidad_unidades`, transformamos encabezados fríos de base de datos en información intuitiva. Un reporte no debe requerir que el usuario conozca la estructura de las tablas para entender lo que está leyendo.

