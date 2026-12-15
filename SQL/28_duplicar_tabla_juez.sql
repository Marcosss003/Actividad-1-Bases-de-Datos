-- =====================================================
-- DUPLICACION DE LA TABLA JUEZ
-- =====================================================
-- Objetivo: crear una copia de la tabla juez
-- utilizando CREATE TABLE AS SELECT (CTAS).
--
-- Requisito previo:
-- Haber creado la tabla juez e insertado sus datos.
--
-- IMPORTANTE:
-- La tabla juez_copia no debe existir previamente.
-- =====================================================

-- PASO 1: comprobar los registros originales
SELECT *
FROM juez
ORDER BY idJuez;


-- PASO 2: contar los jueces originales
SELECT COUNT(*) AS jueces_originales
FROM juez;


-- PASO 3: crear una copia de la tabla y sus datos
CREATE TABLE juez_copia AS
SELECT *
FROM juez;


-- PASO 4: comprobar los registros copiados
SELECT *
FROM juez_copia
ORDER BY idJuez;


-- PASO 5: contar los registros de la copia
SELECT COUNT(*) AS jueces_copiados
FROM juez_copia;


-- PASO 6: comprobar que la nueva tabla existe
SELECT table_name
FROM user_tables
WHERE table_name = 'JUEZ_COPIA';


-- PASO 7: consultar las restricciones de la copia
SELECT constraint_name, constraint_type
FROM user_constraints
WHERE table_name = 'JUEZ_COPIA';
