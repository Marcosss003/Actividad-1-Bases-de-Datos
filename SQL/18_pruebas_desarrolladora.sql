-- =====================================================
-- PRUEBAS DE INTEGRIDAD: DESARROLLADORA
-- =====================================================
-- Objetivo: verificar que Oracle rechaza los datos
-- que incumplen las restricciones de la tabla.
--
-- Requisito previo:
-- Haber ejecutado 10_insercion_desarrolladora.sql.
--
-- Todos los INSERT siguientes deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- Ya existe una desarrolladora con idDes = '1'.
-- Error esperado: ORA-00001
INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('1', 'Empresa de prueba', 'España');


-- PRUEBA 2: clave primaria nula
-- Una PRIMARY KEY no admite valores NULL.
-- Error esperado: ORA-01400
INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES (NULL, 'Empresa de prueba', 'España');


-- PRUEBA 3: nombre obligatorio
-- nombreDes tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('99', NULL, 'España');


-- PRUEBA 4: pais obligatorio
-- pais tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('99', 'Empresa de prueba', NULL);


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM desarrolladora
ORDER BY idDes;
