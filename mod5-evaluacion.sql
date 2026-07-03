DROP TABLE IF EXISTS reparto_soltera_otra_vez;
CREATE TABLE reparto_soltera_otra_vez
(
    nombre character varying(255) NOT NULL,
    temporadas integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);

insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Paz Bascuñán', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Pablo Macaya', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Cristián Arriagada', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Josefina Montané', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Loreto Aravena', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Lorena Bosch', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Nicolás Poblete', 2, true, 85);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Héctor Morales', 3, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Aranzazú Yankovic', 2, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Luis Gnecco', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Catalina Guerra', 3, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Solange Lackington', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Ignacio Garmendia', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Julio González', 3, true, 75);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Antonella Orsini', 3, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Tamara Acosta', 1, false, 60);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Silvia Santelices', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Alejandro Trejo', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Grimanesa Jiménez', 1, false, 60);

DROP TABLE IF EXISTS reparto_papi_ricky;
CREATE TABLE reparto_papi_ricky
(
    nombre character varying(255) NOT NULL,
    capitulos integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);

insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Jorge Zabaleta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Belén Soto', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Tamara Acosta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('María Elena Swett', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Juan Falcón', 135, true, 95);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Silvia Santelices', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Leonardo Perucci', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Teresita Reyes', 135, true, 80);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Luis Gnecco', 135, true, 75);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Alejandro Trejo', 135, true, 65);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Grimanesa Jiménez', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Remigio Remedy', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('María Paz Grandjean', 135, true, 55);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Héctor Morales', 135, true, 50);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('César Caillet', 135, true, 40);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('José Tomás Guzmán', 135, true, 25);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Manuel Aguirre', 135, true, 30);


-- PARTE 1: JOIN

-- Pregunta 1
-- Actores que participaron en ambas teleseries

SELECT
    reparto_soltera_otra_vez.nombre,
    reparto_soltera_otra_vez.sueldo AS sueldo_soltera_otra_vez,
    reparto_papi_ricky.sueldo AS sueldo_papi_ricky,
    reparto_soltera_otra_vez.sueldo + reparto_papi_ricky.sueldo AS sueldo_total
FROM reparto_soltera_otra_vez
INNER JOIN reparto_papi_ricky
ON reparto_soltera_otra_vez.nombre = reparto_papi_ricky.nombre
ORDER BY reparto_soltera_otra_vez.nombre;

-- Pregunta 2
-- Actores que participaron solo en Soltera otra vez
-- y que tienen sueldo mayor a 90

SELECT
    reparto_soltera_otra_vez.nombre,
    reparto_soltera_otra_vez.sueldo
FROM reparto_soltera_otra_vez
LEFT JOIN reparto_papi_ricky
ON reparto_soltera_otra_vez.nombre = reparto_papi_ricky.nombre
WHERE reparto_papi_ricky.nombre IS NULL
AND reparto_soltera_otra_vez.sueldo > 90
ORDER BY reparto_soltera_otra_vez.nombre;

-- Pregunta 3
-- Actores con sueldo menor a 85
-- que participaron solo en una de las dos teleseries

SELECT
    reparto_soltera_otra_vez.nombre,
    'Soltera otra vez' AS teleserie,
    reparto_soltera_otra_vez.sueldo
FROM reparto_soltera_otra_vez
LEFT JOIN reparto_papi_ricky
ON reparto_soltera_otra_vez.nombre = reparto_papi_ricky.nombre
WHERE reparto_papi_ricky.nombre IS NULL
AND reparto_soltera_otra_vez.sueldo < 85

UNION

SELECT
    reparto_papi_ricky.nombre,
    'Papi Ricky' AS teleserie,
    reparto_papi_ricky.sueldo
FROM reparto_papi_ricky
LEFT JOIN reparto_soltera_otra_vez
ON reparto_papi_ricky.nombre = reparto_soltera_otra_vez.nombre
WHERE reparto_soltera_otra_vez.nombre IS NULL
AND reparto_papi_ricky.sueldo < 85

ORDER BY nombre;


-- PARTE 2: MODELO ENTIDAD RELACION

-- actores - reparto_actores - teleseries

-- Crear tablas nuevas

DROP TABLE IF EXISTS reparto_actores;
DROP TABLE IF EXISTS actores;
DROP TABLE IF EXISTS teleseries;

CREATE TABLE actores (
    id_actor SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL
);

CREATE TABLE teleseries (
    id_teleserie SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL
);

CREATE TABLE reparto_actores (
    id_reparto SERIAL PRIMARY KEY,
    id_actor INTEGER NOT NULL,
    id_teleserie INTEGER NOT NULL,
    cantidad INTEGER,
    protagonico BOOLEAN,
    sueldo INTEGER,
    FOREIGN KEY (id_actor) REFERENCES actores(id_actor),
    FOREIGN KEY (id_teleserie) REFERENCES teleseries(id_teleserie)
);


-- Insertar teleseries

INSERT INTO teleseries (nombre) VALUES
('Soltera otra vez'),
('Papi Ricky');


-- Insertar actores

INSERT INTO actores (nombre) VALUES
('Paz Bascuñán'),
('Pablo Macaya'),
('Cristián Arriagada'),
('Josefina Montané'),
('Loreto Aravena'),
('Lorena Bosch'),
('Nicolás Poblete'),
('Héctor Morales'),
('Aranzazú Yankovic'),
('Luis Gnecco'),
('Catalina Guerra'),
('Solange Lackington'),
('Ignacio Garmendia'),
('Julio González'),
('Antonella Orsini'),
('Tamara Acosta'),
('Silvia Santelices'),
('Alejandro Trejo'),
('Grimanesa Jiménez'),
('Jorge Zabaleta'),
('Belén Soto'),
('María Elena Swett'),
('Juan Falcón'),
('Leonardo Perucci'),
('Teresita Reyes'),
('Remigio Remedy'),
('María Paz Grandjean'),
('César Caillet'),
('José Tomás Guzmán'),
('Manuel Aguirre');


-- Insertar reparto de Soltera otra vez
-- En cantidad se guardan las temporadas

INSERT INTO reparto_actores (id_actor, id_teleserie, cantidad, protagonico, sueldo) VALUES
(1, 1, 3, true, 100),
(2, 1, 3, true, 100),
(3, 1, 3, true, 95),
(4, 1, 2, true, 90),
(5, 1, 3, true, 95),
(6, 1, 2, true, 90),
(7, 1, 2, true, 85),
(8, 1, 3, true, 80),
(9, 1, 2, true, 80),
(10, 1, 3, true, 95),
(11, 1, 3, true, 90),
(12, 1, 2, true, 70),
(13, 1, 2, true, 70),
(14, 1, 3, true, 75),
(15, 1, 3, true, 70),
(16, 1, 1, false, 60),
(17, 1, 1, false, 55),
(18, 1, 1, false, 55),
(19, 1, 1, false, 60);


-- Insertar reparto de Papi Ricky
-- En cantidad se guardan los capitulos

INSERT INTO reparto_actores (id_actor, id_teleserie, cantidad, protagonico, sueldo) VALUES
(20, 2, 135, true, 100),
(21, 2, 135, true, 100),
(16, 2, 135, true, 100),
(22, 2, 135, true, 100),
(23, 2, 135, true, 95),
(17, 2, 135, true, 85),
(24, 2, 135, true, 85),
(25, 2, 135, true, 80),
(10, 2, 135, true, 75),
(18, 2, 135, true, 65),
(19, 2, 135, true, 60),
(26, 2, 135, true, 60),
(27, 2, 135, true, 55),
(8, 2, 135, true, 50),
(28, 2, 135, true, 40),
(29, 2, 135, true, 25),
(30, 2, 135, true, 30);


-- Consulta final Parte 2
-- Mostrar teleseries y actores asociados
-- No incluir actores de rol secundario

SELECT
    teleseries.nombre AS teleserie,
    actores.nombre AS actor,
    reparto_actores.cantidad,
    reparto_actores.sueldo
FROM reparto_actores
INNER JOIN actores
ON reparto_actores.id_actor = actores.id_actor
INNER JOIN teleseries
ON reparto_actores.id_teleserie = teleseries.id_teleserie
WHERE reparto_actores.protagonico = true
ORDER BY teleseries.nombre, actores.nombre;
