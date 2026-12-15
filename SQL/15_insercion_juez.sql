-- Insercion de cinco jueces
INSERT INTO juez (idJuez, nombreJuez)
VALUES ('1', 'Carlos Garcia');

INSERT INTO juez (idJuez, nombreJuez)
VALUES ('2', 'Maria Lopez');

INSERT INTO juez (idJuez, nombreJuez)
VALUES ('3', 'Javier Martinez');

INSERT INTO juez (idJuez, nombreJuez)
VALUES ('4', 'Ana Rodriguez');

INSERT INTO juez (idJuez, nombreJuez)
VALUES ('5', 'David Sanchez');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM juez;
