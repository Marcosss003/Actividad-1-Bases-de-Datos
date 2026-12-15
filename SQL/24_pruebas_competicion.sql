-- =====================================================
-- PRUEBAS DE INTEGRIDAD: COMPETICION
-- =====================================================
-- Objetivo: comprobar las restricciones PRIMARY KEY,
-- NOT NULL, FOREIGN KEY y CHECK.
--
-- Requisitos previos:
-- Haber ejecutado los scripts de insercion 12, 14,
-- 15 y 16.
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria duplicada
-- Ya existe una competicion con idCom = '1'.
-- Error esperado: ORA-00001
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('1', 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 2: clave primaria nula
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    (NULL, 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 3: nombre de competicion nulo
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', NULL, 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 4: tipo de competicion nulo
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', NULL, '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 5: codigo postal nulo
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', NULL,
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 6: fecha nula
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '26001',
     NULL, 20, '1');


-- PRUEBA 7: importe de inscripcion nulo
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), NULL, '1');


-- PRUEBA 8: identificador del juez nulo
-- Error esperado: ORA-01400
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, NULL);


-- PRUEBA 9: tipo de competicion inexistente
-- 'INT' no existe en la tabla tipoCompeticion.
-- Error esperado: ORA-02291
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'INT', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 10: codigo postal inexistente
-- '99999' no existe en la tabla cp.
-- Error esperado: ORA-02291
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '99999',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '1');


-- PRUEBA 11: juez inexistente
-- No existe un juez con idJuez = '999'.
-- Error esperado: ORA-02291
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), 20, '999');


-- PRUEBA 12: importe de inscripcion negativo
-- La restriccion CHECK exige importeIns > 0.
-- Error esperado: ORA-02290
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('99', 'Competicion de prueba', 'LOC', '26001',
     TO_DATE('01/12/2026', 'DD/MM/YYYY'), -20, '1');


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM competicion
ORDER BY idCom;

