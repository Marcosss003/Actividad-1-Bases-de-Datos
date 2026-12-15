-- =====================================================
-- PRUEBAS DE INTEGRIDAD: JUEZ
-- =====================================================
-- Objetivo: comprobar las restricciones PRIMARY KEY
-- y NOT NULL de la tabla juez.
--
-- Requisito previo:
-- Haber ejecutado 15_insercion_juez.sql.
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- Ya existe un juez con idJuez = '1'.
-- Error esperado: ORA-00001
INSERT INTO juez (idJuez, nombreJuez)
VALUES ('1', 'Juez de prueba');


-- PRUEBA 2: clave primaria nula
-- Una PRIMARY KEY no admite valores NULL.
-- Error esperado: ORA-01400
INSERT INTO juez (idJuez, nombreJuez)
VALUES (NULL, 'Juez de prueba');


-- PRUEBA 3: nombre del juez nulo
-- nombreJuez tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO juez (idJuez, nombreJuez)
VALUES ('99', NULL);


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM juez
ORDER BY idJuez;
