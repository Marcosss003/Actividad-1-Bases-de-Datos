-- =====================================================
-- PRUEBAS DE INTEGRIDAD: TIPO DE COMPETICION
-- =====================================================
-- Objetivo: comprobar las restricciones PRIMARY KEY,
-- NOT NULL y CHECK de la tabla tipoCompeticion.
--
-- Requisito previo:
-- Haber ejecutado 14_insercion_tipoCompeticion.sql.
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- El identificador 'LOC' ya existe.
-- Error esperado: ORA-00001
INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('LOC', 'Competicion de prueba');


-- PRUEBA 2: clave primaria nula
-- Una PRIMARY KEY no admite valores NULL.
-- Error esperado: ORA-01400
INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES (NULL, 'Competicion de prueba');


-- PRUEBA 3: nombre de competicion nulo
-- nombreTipo es un campo obligatorio.
-- Error esperado: ORA-01400
INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('LOC', NULL);


-- PRUEBA 4: tipo de competicion no permitido
-- La restriccion CHECK solo admite:
-- 'LOC', 'REG', 'NAC' y 'MUN'.
-- Error esperado: ORA-02290
INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('INT', 'Internacional');


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM tipoCompeticion
ORDER BY idTipo;
