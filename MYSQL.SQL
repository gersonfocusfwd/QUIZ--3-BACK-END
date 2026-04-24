CREATE DATABASE IF NOT EXISTS sistema_biblioteca;
USE sistema_biblioteca;


CREATE TABLE autor (
    id_autor INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50),
    PRIMARY KEY (id_autor)
) ENGINE=InnoDB;


CREATE TABLE editorial (
    id_editorial INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(50),
    PRIMARY KEY (id_editorial)
) ENGINE=InnoDB;


CREATE TABLE categoria (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE usuario (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL,
    PRIMARY KEY (id_usuario)
) ENGINE=InnoDB;


-- tabla de los libros principales
CREATE TABLE libro (
    id_libro INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    anio_publicacion INT,
    id_autor INT NOT NULL,
    id_editorial INT NOT NULL,
    PRIMARY KEY (id_libro),
    CONSTRAINT fk_libro_autor FOREIGN KEY (id_autor) 
        REFERENCES autor(id_autor) ON DELETE CASCADE,
    CONSTRAINT fk_libro_editorial FOREIGN KEY (id_editorial) 
        REFERENCES editorial(id_editorial) ON DELETE CASCADE
) ENGINE=InnoDB;


CREATE TABLE libro_categoria (
    id_libro_categoria INT NOT NULL AUTO_INCREMENT,
    id_libro INT NOT NULL,
    id_categoria INT NOT NULL,
    PRIMARY KEY (id_libro_categoria),
    CONSTRAINT fk_cat_libro FOREIGN KEY (id_libro) 
        REFERENCES libro(id_libro) ON DELETE CASCADE,
    CONSTRAINT fk_cat_categoria FOREIGN KEY (id_categoria) 
        REFERENCES categoria(id_categoria) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE prestamo (
    id_prestamo INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    PRIMARY KEY (id_prestamo),
    CONSTRAINT fk_prestamo_usuario FOREIGN KEY (id_usuario) 
        REFERENCES usuario(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB;

-- detalle de los libroa
CREATE TABLE detalle_prestamo (
    id_detalle INT NOT NULL AUTO_INCREMENT,
    id_prestamo INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_devolucion DATE,
    PRIMARY KEY (id_detalle),
    CONSTRAINT fk_detalle_prestamo FOREIGN KEY (id_prestamo) 
        REFERENCES prestamo(id_prestamo) ON DELETE CASCADE,
    CONSTRAINT fk_detalle_libro FOREIGN KEY (id_libro) 
        REFERENCES libro(id_libro) ON DELETE CASCADE
) ENGINE=InnoDB;





SELECT * FROM libro;
SELECT titulo, anio_publicacion FROM libro;

-- en orden 
SELECT * FROM usuario 
ORDER BY fecha_registro DESC;

-- no habia metido la informacion y disque buscandole informacion jeje




INSERT INTO autor (nombre, nacionalidad) VALUES 
('Gabriel García Márquez', 'Colombiana'),
('Isabel Allende', 'Chilena'),
('J.K. Rowling', 'Británica'),
('George R.R. Martin', 'Estadounidense'),
('Miguel de Cervantes', 'Española'),
('Stephen King', 'Estadounidense'),
('Haruki Murakami', 'Japonesa');


INSERT INTO editorial (nombre, pais) VALUES 
('Alfaguara', 'España'),
('Planeta', 'México'),
('Salamandra', 'España'),
('Penguin Random House', 'Estados Unidos'),
('Norma', 'Colombia');



INSERT INTO categoria (nombre) VALUES 
('Fantasía'),
('Realismo Mágico'),
('Terror'),
('Aventura'),
('Clásicos'),
('Drama'),
('Suspenso');


INSERT INTO libro (titulo, anio_publicacion, id_autor, id_editorial) VALUES 
('Cien Años de Soledad', 1967, 1, 1),
('La Casa de los Espíritus', 1982, 2, 2),
('Harry Potter y la Piedra Filosofal', 1997, 3, 3),
('Juego de Tronos', 1996, 4, 4),
('Don Quijote de la Mancha', 1605, 5, 1),
('El It (Eso)', 1986, 6, 4),
('Crónica de una Muerte Anunciada', 1981, 1, 1),
('Tokio Blues', 1987, 7, 2);


INSERT INTO libro_categoria (id_libro, id_categoria) VALUES 
(1, 2), (1, 5), 
(2, 2), (2, 6), 
(3, 1), (3, 4), 
(4, 1), (4, 4), 
(5, 5), (5, 4), 
(6, 3), (6, 7); 


INSERT INTO usuario (nombre, correo, fecha_registro) VALUES 
('Andrey Meza', 'andrey@correo.com', '2026-01-15'),
('Maria Rodriguez', 'maria@correo.com', '2026-02-10'),
('Jose Perez', 'jose@correo.com', '2026-03-05'),
('Lucia Fernandez', 'lucia@correo.com', '2026-04-20');


INSERT INTO prestamo (id_usuario, fecha_prestamo) VALUES 
(1, '2026-04-01'),
(2, '2026-04-10'),
(3, '2026-04-15');


INSERT INTO detalle_prestamo (id_prestamo, id_libro, fecha_devolucion) VALUES 
(1, 1, '2026-04-15'),
(1, 3, '2026-04-15'),
(2, 4, '2026-04-25'),
(3, 6, '2026-04-30');






-- habia ejecutado la informacion de la tabla por partes y tuve un error con la llaves 
-- y se habia fregado y le pedi ayuda a la ia y me dijo que esto limpiaba mis datos y los volvia a llenar poniendo lo mismo que ya tenia 
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE detalle_prestamo;
TRUNCATE TABLE prestamo;
TRUNCATE TABLE libro_categoria;
TRUNCATE TABLE libro;
TRUNCATE TABLE usuario;
TRUNCATE TABLE categoria;
TRUNCATE TABLE editorial;
TRUNCATE TABLE autor;


INSERT INTO autor (id_autor, nombre, nacionalidad) VALUES 
(1, 'Gabriel García Márquez', 'Colombiana'),
(2, 'Isabel Allende', 'Chilena'),
(3, 'J.K. Rowling', 'Británica'),
(4, 'George R.R. Martin', 'Estadounidense'),
(5, 'Miguel de Cervantes', 'Española');

INSERT INTO editorial (id_editorial, nombre, pais) VALUES 
(1, 'Alfaguara', 'España'),
(2, 'Planeta', 'México'),
(3, 'Salamandra', 'España'),
(4, 'Penguin Random House', 'EE.UU.');


INSERT INTO categoria (id_categoria, nombre) VALUES 

(1, 'Fantasía'),
(2, 'Realismo Mágico'),
(3, 'Terror'),
(4, 'Aventura'),
(5, 'Clásicos');



INSERT INTO libro (id_libro, titulo, anio_publicacion, id_autor, id_editorial) VALUES 
(1, 'Cien Años de Soledad', 1967, 1, 1),
(2, 'La Casa de los Espíritus', 1982, 2, 2),
(3, 'Harry Potter', 1997, 3, 3),
(4, 'Juego de Tronos', 1996, 4, 4),
(5, 'Don Quijote', 1605, 5, 1);



INSERT INTO libro_categoria (id_libro, id_categoria) VALUES 
(1, 2), (1, 5),
(2, 2),
(3, 1), (3, 4),
(4, 1),
(5, 5);


INSERT INTO usuario (id_usuario, nombre, correo, fecha_registro) VALUES 
(1, 'Andrey Meza', 'andrey@correo.com', '2026-01-15'),
(2, 'Maria Rodriguez', 'maria@correo.com', '2026-02-10');


INSERT INTO prestamo (id_prestamo, id_usuario, fecha_prestamo) VALUES 
(1, 1, '2026-04-01'),
(2, 2, '2026-04-10');



INSERT INTO detalle_prestamo (id_prestamo, id_libro, fecha_devolucion) VALUES 

(1, 1, '2026-04-15'),
(1, 3, '2026-04-15'),
(2, 4, '2026-04-25');


-- me dijo que esto vuelve a activar las llaves
SET FOREIGN_KEY_CHECKS = 1;


-- aqui tenemos nivel 1 consultas basitas
SELECT * FROM libro;

SELECT titulo, anio_publicacion 
FROM libro;

SELECT * FROM usuario 
ORDER BY fecha_registro DESC;

-- aqui tenemos las consultas numero 2 -JOIN ------

SELECT l.titulo AS "Título del Libro", a.nombre AS "Nombre del Autor"  FROM libro l
INNER JOIN autor a ON l.id_autor = a.id_autor;


SELECT l.titulo AS "titulo del libro" , e.nombre AS "nombre editorial " , e.pais AS "pais" FROM libro l
INNER JOIN editorial e ON l.id_editorial = e.id_editorial; 

SELECT l.titulo AS "Libro", c.nombre AS "Categoría "  FROM libro l
INNER JOIN libro_categoria lc ON l.id_libro = lc.id_libro
INNER JOIN categoria c ON lc.id_categoria = c.id_categoria;


-- aqui estan las consultas numero 3 -----

SELECT u.nombre AS "Usuario", l.titulo AS "Libro", p.fecha_prestamo AS "Fecha de Salida"  FROM usuario u
JOIN prestamo p ON u.id_usuario = p.id_usuario
JOIN detalle_prestamo dp ON p.id_prestamo = dp.id_prestamo
JOIN libro l ON dp.id_libro = l.id_libro;


SELECT l.titulo AS "Libro Pendiente", u.nombre AS "Poseedor", p.fecha_prestamo AS "Prestado el" FROM libro l
JOIN detalle_prestamo dp ON l.id_libro = dp.id_libro
JOIN prestamo p ON dp.id_prestamo = p.id_prestamo
JOIN usuario u ON p.id_usuario = u.id_usuario
WHERE dp.fecha_devolucion IS NULL;



SELECT p.id_prestamo AS "Folio", u.nombre AS "Cliente", l.titulo AS "Obra", a.nombre AS "Autor",p.fecha_prestamo AS "Fecha Prestado",dp.fecha_devolucion AS "Fecha Entrega"
FROM prestamo p
JOIN usuario u ON p.id_usuario = u.id_usuario
JOIN detalle_prestamo dp ON p.id_prestamo = dp.id_prestamo
JOIN libro l ON dp.id_libro = l.id_libro
JOIN autor a ON l.id_autor = a.id_autor
ORDER BY p.fecha_prestamo DESC;


-- las consultas numero 4 :3

SELECT c.nombre AS "Categoría", COUNT(lc.id_libro) AS "Total de Libros"
FROM categoria c
JOIN libro_categoria lc ON c.id_categoria = lc.id_categoria
GROUP BY c.nombre
ORDER BY COUNT(lc.id_libro) DESC;

SELECT u.nombre AS "Usuario", COUNT(p.id_prestamo) AS "Cantidad de Préstamos"
FROM usuario u
JOIN prestamo p ON u.id_usuario = p.id_usuario
GROUP BY u.nombre
ORDER BY 2 DESC; 


SELECT e.nombre AS "Editorial", COUNT(l.id_libro) AS "Libros Publicados"
FROM editorial e
JOIN libro l ON e.id_editorial = l.id_editorial
GROUP BY e.nombre;

-- las consultas 5

SELECT u.nombre AS "Usuario+prestamos", COUNT(p.id_prestamo) AS "Total de Préstamos"
FROM usuario u
JOIN prestamo p ON u.id_usuario = p.id_usuario
GROUP BY u.nombre
ORDER BY COUNT(p.id_prestamo) DESC



SELECT l.titulo AS "Libro Más Popular", COUNT(dp.id_libro) AS "Veces Prestado"
FROM libro l
JOIN detalle_prestamo dp ON l.id_libro = dp.id_libro
GROUP BY l.titulo
ORDER BY COUNT(dp.id_libro) DESC



SELECT c.nombre AS "Género Favorito", COUNT(dp.id_libro) AS "Total de Préstamos"FROM categoria c
JOIN libro_categoria lc ON c.id_categoria = lc.id_categoria
JOIN detalle_prestamo dp ON lc.id_libro = dp.id_libro
GROUP BY c.nombre
ORDER BY 2 DESC

