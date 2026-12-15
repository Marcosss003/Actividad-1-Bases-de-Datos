-- =====================================================
-- PRUEBAS DE INTEGRIDAD: INSCRIPCION
-- =====================================================
-- Objetivo: verificar las restricciones PRIMARY KEY,
-- NOT NULL y FOREIGN KEY de la tabla inscripcion.
--
-- Requisitos previos:
-- Haber ejecutado los scripts de insercion
-- de jugador, competicion e inscripcion.
--
-- Todas las inserciones deben producir errores.
-- =====================================================

-- PRUEBA 1: clave primaria compuesta duplicada
-- Ya existe la inscripcion ('1', '1').
-- Error esperado: ORA-00001
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES ('1', '1',
        TO_DATE('01/12/2026', 'DD/MM/YYYY'));


-- PRUEBA 2: identificador de competicion nulo
-- idComp forma parte de la clave primaria.
-- Error esperado: ORA-01400
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES (NULL, '1',
        TO_DATE('01/12/2026', 'DD/MM/YYYY'));


-- PRUEBA 3: identificador de jugador nulo
-- idJug forma parte de la clave primaria.
-- Error esperado: ORA-01400
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES ('1', NULL,
        TO_DATE('01/12/2026', 'DD/MM/YYYY'));


-- PRUEBA 4: fecha de inscripcion nula
-- fechaInsc tiene la restriccion NOT NULL.
-- Error esperado: ORA-01400
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES ('1', '2', NULL);


-- PRUEBA 5: competicion inexistente
-- No existe una competicion con idCom = '999'.
-- Error esperado: ORA-02291
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES ('999', '1',
        TO_DATE('01/12/2026', 'DD/MM/YYYY'));


-- PRUEBA 6: jugador inexistente
-- No existe un jugador con idJug = '999'.
-- Error esperado: ORA-02291
INSERT INTO inscripcion (idComp, idJug, fechaInsc)
VALUES ('1', '999',
        TO_DATE('01/12/2026', 'DD/MM/YYYY'));


-- COMPROBACION FINAL
-- Los registros invalidos no deben haberse insertado.
SELECT *
FROM inscripcion
ORDER BY idComp, idJug;


