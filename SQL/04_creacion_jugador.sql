CREATE TABLE jugador (
    idJug VARCHAR2(5) NOT NULL,
    nombreJug VARCHAR2(100) NOT NULL,
    direccionJug VARCHAR2(150) NOT NULL,
    cp VARCHAR2(5) NOT NULL,
    tlfJug VARCHAR2(15) NOT NULL,

    CONSTRAINT pk_jugador
        PRIMARY KEY (idJug),

    CONSTRAINT fk_jugador_cp
        FOREIGN KEY (cp)
        REFERENCES cp(idcp)
);
