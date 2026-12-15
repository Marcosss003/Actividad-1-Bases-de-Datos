-- Insercion de cinco jugadores
INSERT INTO jugador (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES ('1', 'Alejandro Garcia', 'Calle Mayor 10', '26001', '600000001');

INSERT INTO jugador (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES ('2', 'Laura Martinez', 'Calle Alfonso 15', '50001', '600000002');

INSERT INTO jugador (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES ('3', 'Daniel Lopez', 'Calle Sol 20', '28001', '600000003');

INSERT INTO jugador (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES ('4', 'Sofia Sanchez', 'Calle Marina 8', '08001', '600000004');

INSERT INTO jugador (idJug, nombreJug, direccionJug, cp, tlfJug)
VALUES ('5', 'Pablo Fernandez', 'Calle Feria 12', '41001', '600000005');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM jugador;
