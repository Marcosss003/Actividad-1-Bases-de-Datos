-- Insercion de cinco competiciones
INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('1', 'Torneo de League of Legends', 'LOC', '26001',
     TO_DATE('15/12/2026', 'DD/MM/YYYY'), 10, '1');

INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('2', 'Campeonato de Valorant', 'REG', '50001',
     TO_DATE('20/12/2026', 'DD/MM/YYYY'), 20, '2');

INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('3', 'Copa de Fortnite', 'NAC', '28001',
     TO_DATE('10/01/2027', 'DD/MM/YYYY'), 30, '3');

INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('4', 'Mundial de Counter Strike', 'MUN', '08001',
     TO_DATE('15/01/2027', 'DD/MM/YYYY'), 50, '4');

INSERT INTO competicion
    (idCom, nombreCom, idTipo, cp, fecha, importeIns, idJuez)
VALUES
    ('5', 'Torneo de Rocket League', 'LOC', '41001',
     TO_DATE('25/01/2027', 'DD/MM/YYYY'), 15, '5');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM competicion;
