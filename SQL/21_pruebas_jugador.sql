-- =====================================================
-- PRUEBAS DE INTEGRIDAD: JUGADOR
-- =====================================================
-- Objetivo: comprobar las restricciones PRIMARY KEY,
-- NOT NULL y FOREIGN KEY de la tabla jugador.
--
-- Requisitos previos:
-- 12_insercion_cp.sql
-- 13_insercion_jugador.sql
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- Ya existe un jugador con idJug = '1'.
-- Error esperado: ORA-00001
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('1', 'Jugador de prueba', 'Calle Prueba 1',
     '26001', '600123456');


-- PRUEBA 2: clave primaria nula
-- Una PRIMARY KEY no admite valores NULL.
-- Error esperado: ORA-01400
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    (NULL, 'Jugador de prueba', 'Calle Prueba 1',
     '26001', '600123456');


-- PRUEBA 3: nombre del jugador nulo
-- nombreJug tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('99', NULL, 'Calle Prueba 1',
     '26001', '600123456');


-- PRUEBA 4: direccion nula
-- direccionJug es un campo obligatorio.
-- Error esperado: ORA-01400
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('99', 'Jugador de prueba', NULL,
     '26001', '600123456');


-- PRUEBA 5: codigo postal nulo
-- cp tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('99', 'Jugador de prueba', 'Calle Prueba 1',
     NULL, '600123456');


-- PRUEBA 6: telefono nulo
-- tlfJug tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('99', 'Jugador de prueba', 'Calle Prueba 1',
     '26001', NULL);


-- PRUEBA 7: codigo postal inexistente
-- No existe el codigo postal '99999' en la tabla cp.
-- Error esperado: ORA-02291
INSERT INTO jugador
    (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES
    ('99', 'Jugador de prueba', 'Calle Prueba 1',
     '99999', '600123456');


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM jugador
ORDER BY idJug;
