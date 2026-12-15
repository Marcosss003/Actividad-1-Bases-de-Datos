-- Insercion de los cuatro tipos de competicion permitidos
INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('LOC', 'Local');

INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('REG', 'Regional');

INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('NAC', 'Nacional');

INSERT INTO tipoCompeticion (idTipo, nombreTipo)
VALUES ('MUN', 'Mundial');

COMMIT;

-- Comprobacion de los tipos de competicion
SELECT * FROM tipoCompeticion;
