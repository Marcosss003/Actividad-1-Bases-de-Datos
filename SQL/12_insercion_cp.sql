-- Insercion de cinco codigos postales
INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('26001', 'Logrono', 'La Rioja');

INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('50001', 'Zaragoza', 'Zaragoza');

INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('28001', 'Madrid', 'Madrid');

INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('08001', 'Barcelona', 'Barcelona');

INSERT INTO cp (idcp, ciudad, provincia)
VALUES ('41001', 'Sevilla', 'Sevilla');

COMMIT;

-- Comprobacion de los registros insertados
SELECT * FROM cp;
