-- =====================================================
-- ELIMINACION DE LA TABLA INSCRIPCION
-- =====================================================
-- Objetivo: eliminar la tabla inscripcion mediante
-- DROP TABLE y comprobar que deja de existir.
--
-- Requisito previo:
-- Haber completado las pruebas de integridad
-- y las operaciones sobre sus registros.
--
-- IMPORTANTE:
-- DROP TABLE es una instruccion DDL.
-- Oracle realiza una confirmacion implicita.
-- No debe ejecutarse hasta finalizar las pruebas.
-- =====================================================

-- PASO 1: comprobar que la tabla existe
SELECT table_name
FROM user_tables
WHERE table_name = 'INSCRIPCION';


-- PASO 2: consultar los registros existentes
SELECT COUNT(*) AS inscripciones_existentes
FROM inscripcion;


-- PASO 3: eliminar la tabla
DROP TABLE inscripcion;


-- PASO 4: comprobar que ya no existe
SELECT table_name
FROM user_tables
WHERE table_name = 'INSCRIPCION';


-- PASO 5: comprobar su ausencia en el esquema
-- Esta consulta debe devolver cero registros.
SELECT COUNT(*) AS tablas_encontradas
FROM user_tables
WHERE table_name = 'INSCRIPCION';
