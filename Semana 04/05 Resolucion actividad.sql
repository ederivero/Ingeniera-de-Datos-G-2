CREATE TABLE matricula_original (
matricula_id INTEGER,
curso_codigo VARCHAR(10),
fecha_matricula DATE,
alumno_id INTEGER,
alumno_nombre VARCHAR(100),
alumno_ciudad VARCHAR(60),
curso_nombre VARCHAR(100),
creditos INTEGER,
nota NUMERIC(4,1),
PRIMARY KEY (matricula_id, curso_codigo)
);



INSERT INTO matricula_original VALUES
(1, 'MAT101', '2026-03-02', 5, 'Carla Huanca', 'Arequipa', 'Ingles I', 4, 15.5),
(1, 'MAT102', '2026-03-02', 5, 'Carla Huanca', 'Arequipa', 'Portugues', 4, 17.0),
(2, 'MAT101', '2026-03-04', 6, 'Jorge Paredes', 'Cusco', 'Ingles I', 4, 12.0),
(2, 'MAT103', '2026-03-04', 6, 'Jorge Paredes', 'Cusco', 'Inglés básico', 3, 14.0),
(3, 'MAT101', '2026-03-05', 7, 'Lucía Ramos', 'Arequipa', 'Ingles I', 4, 18.0),
(3, 'MAT102', '2026-03-05', 7, 'Lucía Ramos', 'Arequipa', 'Portugues', 4, 13.5),
(3, 'MAT103', '2026-03-05', 7, 'Lucía Ramos', 'Arequipa', 'Inglés básico', 3, 16.0),
(4, 'MAT102', '2026-03-10', 8, 'Mario Condori', 'Puno', 'Portugues', 4, 11.0),
(5, 'MAT103', '2026-04-01', 5, 'Carla Huanca', 'Arequipa', 'Inglés básico', 3, 19.0);


CREATE TABLE alumnos (
    alumno_id     INTEGER      PRIMARY KEY,
    alumno_nombre VARCHAR(100) NOT NULL,
    alumno_ciudad VARCHAR(60)
);


CREATE TABLE cursos (
    curso_codigo VARCHAR(10)  PRIMARY KEY,
    curso_nombre VARCHAR(100) NOT NULL,
    creditos     INTEGER      NOT NULL
);

CREATE TABLE matriculas (
    matricula_id    INTEGER PRIMARY KEY,
    fecha_matricula DATE    NOT NULL,
    alumno_id       INTEGER NOT NULL,
    CONSTRAINT fk_matricula_alumno
        FOREIGN KEY (alumno_id) REFERENCES alumnos (alumno_id)
);


CREATE TABLE matricula_detalles (
    matricula_id INTEGER     NOT NULL,
    curso_codigo VARCHAR(10) NOT NULL,
    nota         NUMERIC(4,1),
    PRIMARY KEY (matricula_id, curso_codigo),
    CONSTRAINT fk_detalle_matricula
        FOREIGN KEY (matricula_id) REFERENCES matriculas (matricula_id),
    CONSTRAINT fk_detalle_curso
        FOREIGN KEY (curso_codigo) REFERENCES cursos (curso_codigo)
);

-- Modificar la tabla de alumnos para cambiar la restriccion de la columna alumno_ciudad a que 
-- no pueda tener valores vacios
ALTER TABLE alumnos
    ALTER COLUMN alumno_ciudad SET NOT NULL; 

-- Modificar la tabla cursos para añadir una restriccion en la columna de creditos para que no pueda 
-- ser negativo
ALTER TABLE cursos
    ADD CONSTRAINT chk_creditos CHECK (creditos > 0);

-- Modificar la tabla matricula_detalles para que la nota sea entre 0 y 20
ALTER TABLE matricula_detalles
    ADD CONSTRAINT chk_nota CHECK (nota BETWEEN 0 AND 20); 


INSERT INTO alumnos (alumno_id, alumno_nombre, alumno_ciudad) VALUES
(5, 'Carla Huanca',  'Arequipa'),
(6, 'Jorge Paredes', 'Cusco'),
(7, 'Lucía Ramos',   'Arequipa'),
(8, 'Mario Condori', 'Puno');


INSERT INTO cursos (curso_codigo, curso_nombre, creditos) VALUES
('MAT101', 'Ingles I',      4),
('MAT102', 'Portugues',     4),
('MAT103', 'Inglés básico', 3);



INSERT INTO matriculas (matricula_id, fecha_matricula, alumno_id) VALUES
(1, '2026-03-02', 5),
(2, '2026-03-04', 6),
(3, '2026-03-05', 7),
(4, '2026-03-10', 8),
(5, '2026-04-01', 5);



INSERT INTO matricula_detalles (matricula_id, curso_codigo, nota) VALUES
(1, 'MAT101', 15.5),
(1, 'MAT102', 17.0),
(2, 'MAT101', 12.0),
(2, 'MAT103', 14.0),
(3, 'MAT101', 18.0),
(3, 'MAT102', 13.5),
(3, 'MAT103', 16.0),
(4, 'MAT102', 11.0),
(5, 'MAT103', 19.0);



-- Actualizar las matricula_detalles para que la nota sea 14.5 donde el id sea 2 y el curso sea MAT103
UPDATE matricula_detalles
SET nota = 14.5
WHERE matricula_id = 2 AND curso_codigo = 'MAT103';



-- Eliminar las matricula_detalles cuando el id sea 4 y el curso sea MAT102
DELETE FROM matricula_detalles
WHERE matricula_id = 4 AND curso_codigo = 'MAT102';


-- 4.a Nombres de los alumnos de Arequipa
SELECT alumno_nombre
FROM alumnos
WHERE alumno_ciudad = 'Arequipa';

-- 4.b Cursos de 4 creditos ordenados por nombre
SELECT curso_codigo, curso_nombre, creditos
FROM cursos
WHERE creditos = 4
ORDER BY curso_nombre;

-- 4.c Matriculas con el nombre del alumno
SELECT m.matricula_id, m.fecha_matricula, a.alumno_nombre
FROM matriculas m
JOIN alumnos a ON a.alumno_id = m.alumno_id;

-- 4.d Cursos, notas y alumno de cada matricula
SELECT m.matricula_id, c.curso_nombre, md.nota, a.alumno_nombre
FROM matricula_detalles md
JOIN matriculas m ON m.matricula_id = md.matricula_id
JOIN cursos c ON c.curso_codigo = md.curso_codigo
JOIN alumnos a ON a.alumno_id = m.alumno_id;

-- 4.e Los alumnos cuya nota sea al menos 15 en cursos de 4 creditos
SELECT DISTINCT a.alumno_nombre
FROM matricula_detalles md
JOIN matriculas m ON m.matricula_id = md.matricula_id
JOIN alumnos a ON a.alumno_id = m.alumno_id
JOIN cursos c ON c.curso_codigo = md.curso_codigo
WHERE md.nota >= 15 AND c.creditos = 4;

-- 4.f Alumnos de Arequipa o Cusco
SELECT alumno_nombre, alumno_ciudad
FROM alumnos
WHERE alumno_ciudad IN ('Arequipa', 'Cusco');

SELECT alumno_nombre, alumno_ciudad
FROM alumnos
WHERE alumno_ciudad = 'Arequipa' OR alumno_ciudad  = 'Cusco';

-- 4.g Matriculas desde marzo de las mas reciente a la mas antigua
SELECT matricula_id, fecha_matricula
FROM matriculas
WHERE fecha_matricula >= '2026-03-01'
ORDER BY fecha_matricula DESC;


