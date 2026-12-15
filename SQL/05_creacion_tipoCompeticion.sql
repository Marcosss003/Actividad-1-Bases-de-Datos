CREATE TABLE tipoCompeticion (
    idTipo VARCHAR2(3) NOT NULL,
    nombreTipo VARCHAR2(50) NOT NULL,

    CONSTRAINT pk_tipo_competicion
        PRIMARY KEY (idTipo),

    CONSTRAINT chk_tipo_competicion
        CHECK (idTipo IN ('LOC', 'REG', 'NAC', 'MUN'))
);
