-- =====================================================
-- ELIMINACION TOTAL DE REGISTROS: INSCRIPCION
-- =====================================================
-- Objetivo: eliminar todos los registros de la tabla
-- inscripcion sin modificar su estructura.
--
-- Requisito previo:
-- Haber ejecutado 17_insercion_inscripcion.sql.
--
-- IMPORTANTE:
-- Este script modifica los datos de forma permanente
-- una vez ejecutado COMMIT.
-- =====================================================

-- PASO 1: comprobar los registros existentes
SELECT *
FROM inscripcion
ORDER BY idComp, idJug;


-- PASO 2: contar los registros antes de eliminarlos
SELECT COUNT(*) AS registros_antes
FROM inscripcion;


-- PASO 3: eliminar todos los registros
DELETE FROM inscripcion;


-- PASO 4: confirmar la eliminacion
COMMIT;


-- PASO 5: comprobar que la tabla esta vacia
SELECT COUNT(*) AS registros_despues
FROM inscripcion;


-- PASO 6: visualizar el resultado
SELECT *
FROM inscripcion;
