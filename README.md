# 🎮 Gestión de Competiciones de Videojuegos | Oracle SQL

Proyecto académico desarrollado para la asignatura de **Bases de Datos** de la **Universidad Internacional de La Rioja (UNIR)**.

## 📌 Descripción del proyecto

Este proyecto consiste en el diseño, implementación y validación de una base de datos relacional para gestionar competiciones de videojuegos.

La base de datos permite organizar información sobre desarrolladoras, videojuegos, jugadores, códigos postales, tipos de competiciones, jueces e inscripciones.

Se ha desarrollado utilizando Oracle SQL y aplicando diferentes restricciones para garantizar la integridad y coherencia de los datos.

## 🛠️ Tecnologías utilizadas

- Oracle Database
- Oracle SQL Developer
- SQL (DDL y DML)
- Git y GitHub

## 🗃️ Modelo de datos

La base de datos está formada por ocho tablas relacionadas:

| Tabla | Descripción |
|---|---|
| `desarrolladora` | Empresas desarrolladoras de videojuegos |
| `juego` | Videojuegos asociados a sus desarrolladoras |
| `cp` | Códigos postales, ciudades y provincias |
| `jugador` | Información de los jugadores |
| `tipoCompeticion` | Clasificación de las competiciones |
| `juez` | Jueces responsables de las competiciones |
| `competicion` | Información de los torneos organizados |
| `inscripcion` | Inscripciones de jugadores en competiciones |

### Relaciones principales

- `juego.idDes` referencia `desarrolladora.idDes`.
- `jugador.cp` referencia `cp.idcp`.
- `competicion.idTipo` referencia `tipoCompeticion.idTipo`.
- `competicion.cp` referencia `cp.idcp`.
- `competicion.idJuez` referencia `juez.idJuez`.
- `inscripcion.idComp` referencia `competicion.idCom`.
- `inscripcion.idJug` referencia `jugador.idJug`.

La tabla `inscripcion` utiliza una clave primaria compuesta por `idComp` e `idJug`.

## 🔐 Restricciones de integridad

Las restricciones permiten establecer reglas para impedir que se almacenen datos que incumplan las condiciones definidas en el modelo.

### PRIMARY KEY

La restricción `PRIMARY KEY` identifica de forma única cada registro de una tabla. No admite valores nulos ni duplicados.

**Sintaxis general:**

```sql
CREATE TABLE nombre_tabla (
    id VARCHAR2(5) NOT NULL,
    CONSTRAINT nombre_restriccion
        PRIMARY KEY (id)
);
```

**Ejemplo del proyecto:**

```sql
CONSTRAINT pk_jugador
    PRIMARY KEY (idJug)
```

En la tabla `jugador`, esta restricción impide registrar dos jugadores con el mismo identificador.

También se utilizan claves primarias compuestas, como en la tabla `inscripcion`:

```sql
CONSTRAINT pk_inscripcion
    PRIMARY KEY (idComp, idJug)
```

En este caso, la combinación de ambos identificadores debe ser única.

### FOREIGN KEY

La restricción `FOREIGN KEY` permite establecer relaciones entre tablas y mantener la integridad referencial.

**Sintaxis general:**

```sql
CONSTRAINT nombre_restriccion
    FOREIGN KEY (columna)
    REFERENCES tabla_referenciada(columna)
```

**Ejemplo del proyecto:**

```sql
CONSTRAINT fk_juego_desarrolladora
    FOREIGN KEY (idDes)
    REFERENCES desarrolladora(idDes)
```

De esta manera, un videojuego solamente puede referenciar una desarrolladora existente.

### CHECK

La restricción `CHECK` permite establecer una condición lógica que deben cumplir los valores almacenados.

**Sintaxis general:**

```sql
CONSTRAINT nombre_restriccion
    CHECK (condicion)
```

**Ejemplo 1: tipos de competición permitidos**

```sql
CONSTRAINT chk_tipo_competicion
    CHECK (idTipo IN ('LOC', 'REG', 'NAC', 'MUN'))
```

Esta restricción limita los identificadores a cuatro valores: local, regional, nacional y mundial.

**Ejemplo 2: importe de inscripción positivo**

```sql
CONSTRAINT chk_importe_positivo
    CHECK (importeIns > 0)
```

Impide registrar importes negativos o iguales a cero. La columna también tiene `NOT NULL`, que evita almacenar valores nulos.

### NOT NULL

La restricción `NOT NULL` obliga a proporcionar un valor para una columna.

```sql
nombreJug VARCHAR2(100) NOT NULL
```

En este ejemplo, un jugador no puede registrarse sin nombre.

## 🧩 Decisiones de diseño

Se han utilizado tipos de datos adecuados a la finalidad de cada atributo:

- `VARCHAR2` para nombres, direcciones y códigos identificativos.
- `VARCHAR2(5)` para identificadores tratados como códigos dentro de este modelo.
- `VARCHAR2(5)` para códigos postales, conservando posibles ceros iniciales.
- `VARCHAR2(15)` para números de teléfono.
- `NUMBER` para valores cuantitativos, como la clasificación PEGI y los importes de inscripción.
- `DATE` para fechas de competiciones e inscripciones.

Un identificador también puede ser numérico si el diseño lo requiere. En este proyecto se ha optado por representar los identificadores mediante cadenas para tratarlos como códigos y mantener uniformidad entre claves primarias y externas.

## 📂 Organización del repositorio

Los 29 scripts SQL están organizados en la carpeta `SQL/`:

| Scripts | Funcionalidad |
|---|---|
| `01–08` | Creación de tablas y restricciones |
| `09` | Comprobación de tablas creadas |
| `10–17` | Inserción de datos iniciales |
| `18–25` | Pruebas de integridad |
| `26` | Eliminación total de inscripciones |
| `27` | Eliminación parcial de jugadores |
| `28` | Duplicación de la tabla juez |
| `29` | Eliminación de la tabla inscripcion |

## ▶️ Orden de ejecución

Para reproducir la práctica en una base de datos de pruebas:

1. Ejecutar los scripts `01–08` para crear las tablas.
2. Ejecutar `09` para comprobar su existencia.
3. Ejecutar `10–17` para insertar los registros iniciales.
4. Ejecutar las pruebas `18–25` individualmente, comprobando los errores esperados.
5. Ejecutar `26–27` para realizar las eliminaciones.
6. Ejecutar `28` para duplicar la tabla `juez`.
7. Ejecutar `29` para eliminar la tabla `inscripcion`.

**Advertencia:** los scripts de pruebas contienen inserciones intencionadamente inválidas. Los scripts finales modifican o eliminan datos y estructuras, por lo que deben ejecutarse únicamente en un entorno de pruebas.

## 🧪 Pruebas de integridad

Las pruebas comprueban que Oracle detecta operaciones que incumplen las restricciones del esquema.

| Código Oracle | Situación |
|---|---|
| `ORA-00001` | Valor duplicado en una restricción de unicidad |
| `ORA-01400` | Intento de insertar NULL en una columna obligatoria |
| `ORA-02290` | Incumplimiento de una restricción CHECK |
| `ORA-02291` | Referencia a un registro padre inexistente |

Estas comprobaciones ayudan a validar el comportamiento de las reglas de integridad establecidas.

## 📚 Objetivos de aprendizaje

El desarrollo del proyecto ha permitido trabajar con los fundamentos de las bases de datos relacionales, especialmente:

- Diseño y creación de tablas relacionadas.
- Elección de tipos de datos.
- Definición de claves primarias y externas.
- Aplicación y validación de restricciones.
- Inserción y consulta de registros.
- Eliminación y duplicación de tablas.
- Interpretación de errores de Oracle SQL.

## 👨‍💻 Autor

**Marcos Saenz**

Grado en Diseño y Desarrollo de Videojuegos

Universidad Internacional de La Rioja (UNIR)

2026
