
CREATE TABLE juego (
    idJue VARCHAR2(5) NOT NULL,
    nombreJue VARCHAR2(100) NOT NULL,
    pegi NUMBER(2) NOT NULL,
    idDes VARCHAR2(5) NOT NULL,

    CONSTRAINT pk_juego
        PRIMARY KEY (idJue),

    CONSTRAINT fk_juego_desarrolladora
        FOREIGN KEY (idDes)
        REFERENCES desarrolladora(idDes)
);
