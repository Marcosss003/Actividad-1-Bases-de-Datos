CREATE TABLE juez (
    idJuez VARCHAR2(5) NOT NULL,
    nombreJuez VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_juez
        PRIMARY KEY (idJuez)
);
