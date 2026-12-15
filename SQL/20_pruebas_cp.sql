-- =====================================================
-- PRUEBAS DE INTEGRIDAD: CP
-- =====================================================
-- Objetivo: verificar que Oracle rechaza los datos
-- que incumplen las restricciones PRIMARY KEY
-- y NOT NULL de la tabla cp.
--
-- Requisito previo:
-- Haber ejecutado 12_insercion_cp.sql.
--
-- Todos los INSERT siguientes deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- El codigo postal '26001' ya existe.
-- Error esperado: ORA-00001
INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('26001', 'Ciudad de prueba', 'Provincia de prueba');


-- PRUEBA 2: clave primaria nula
-- Una clave primaria no permite valores NULL.
-- Error esperado: ORA-01400
INSERT INTO cp (idcp, ciudad, provincia)
VALUES (NULL, 'Ciudad de prueba', 'Provincia de prueba');


-- PRUEBA 3: ciudad nula
-- El campo ciudad tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('99999', NULL, 'Provincia de prueba');


-- PRUEBA 4: provincia nula
-- El campo provincia tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('99999', 'Ciudad de prueba', NULL);


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM cp
ORDER BY idcp;
