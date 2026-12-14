
CREATE TABLE desarrolladora (
    idDes VARCHAR2(5) NOT NULL,
    nombreDes VARCHAR2(100) NOT NULL,
    pais VARCHAR2(50) NOT NULL,

    CONSTRAINT pk_desarrolladora
        PRIMARY KEY (idDes)
);
