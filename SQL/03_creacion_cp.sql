CREATE TABLE cp (
    idcp VARCHAR2(5) NOT NULL,
    ciudad VARCHAR2(100) NOT NULL,
    provincia VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_cp
        PRIMARY KEY (idcp)
);
