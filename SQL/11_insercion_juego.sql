-- Insercion de cinco videojuegos
INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('1', 'Mario Kart 8 Deluxe', 3, '1');

INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('2', 'Assassins Creed Mirage', 18, '2');

INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('3', 'GTA V', 18, '3');

INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('4', 'Cyberpunk 2077', 18, '4');

INSERT INTO juego (idJue, nombreJue, pegi, idDes)
VALUES ('5', 'Street Fighter 6', 12, '5');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM juego;
