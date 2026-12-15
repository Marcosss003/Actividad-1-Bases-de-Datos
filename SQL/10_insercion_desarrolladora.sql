-- Insercion de cinco desarrolladoras
INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('1', 'Nintendo', 'Japon');

INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('2', 'Ubisoft', 'Francia');

INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('3', 'Rockstar Games', 'Estados Unidos');

INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('4', 'CD Projekt Red', 'Polonia');

INSERT INTO desarrolladora (idDes, nombreDes, pais)
VALUES ('5', 'Capcom', 'Japon');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM desarrolladora;
