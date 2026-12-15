-- =====================================================
-- PRUEBAS DE INTEGRIDAD: JUEGO
-- =====================================================
-- Objetivo: comprobar las restricciones PRIMARY KEY,
-- NOT NULL y FOREIGN KEY de la tabla juego.
--
-- Requisitos previos:
-- 10_insercion_desarrolladora.sql
-- 11_insercion_juego.sql
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- Ya existe un juego con idJue = '1'.
-- Error esperado: ORA-00001
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('1', 'Juego de prueba', 18, '1');


-- PRUEBA 2: clave primaria nula
-- Una clave primaria no puede contener NULL.
-- Error esperado: ORA-01400
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES (NULL, 'Juego de prueba', 18, '1');


-- PRUEBA 3: nombre del juego nulo
-- nombreJue tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('99', NULL, 18, '1');


-- PRUEBA 4: clasificacion PEGI nula
-- pegi es un campo obligatorio.
-- Error esperado: ORA-01400
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('99', 'Juego de prueba', NULL, '1');


-- PRUEBA 5: desarrolladora nula
-- idDes tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('99', 'Juego de prueba', 18, NULL);


-- PRUEBA 6: segunda comprobacion de idDes nulo
-- Repetimos la prueba para verificar el mismo error.
-- Error esperado: ORA-01400
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('99', 'Juego de prueba', 18, NULL);


-- PRUEBA 7: clave externa inexistente
-- No existe una desarrolladora con idDes = '999'.
-- Error esperado: ORA-02291
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('99', 'Juego de prueba', 18, '999');


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM juego
ORDER BY idJue;
