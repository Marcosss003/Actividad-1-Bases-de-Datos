-- =====================================================
-- ELIMINACION PARCIAL DE REGISTROS: JUGADOR
-- =====================================================
-- Objetivo: eliminar determinados jugadores mediante
-- una condicion WHERE, conservando los demas.
--
-- Requisitos previos:
-- Haber ejecutado 13_insercion_jugador.sql.
-- Haber vaciado previamente la tabla inscripcion
-- para evitar conflictos con las claves externas.
--
-- IMPORTANTE:
-- COMMIT confirma la eliminacion de los registros.
-- =====================================================

-- PASO 1: comprobar los jugadores existentes
SELECT *
FROM jugador
ORDER BY idJug;


-- PASO 2: contar los registros iniciales
SELECT COUNT(*) AS jugadores_antes
FROM jugador;


-- PASO 3: eliminar los jugadores con ID '4' y '5'
DELETE FROM jugador
WHERE idJug IN ('4', '5');


-- PASO 4: confirmar los cambios
COMMIT;


-- PASO 5: comprobar los registros restantes
SELECT COUNT(*) AS jugadores_despues
FROM jugador;


-- PASO 6: visualizar los jugadores conservados
SELECT *
FROM jugador
ORDER BY idJug;
