-- DARA - Instalacion limpia para MariaDB 10.4 (XAMPP).
-- Ejecutar como root DESPUES de haber borrado dara.
-- Este script no elimina bases de datos ni cuentas existentes.
-- No ejecutar por segunda vez sobre una base que ya contiene datos.
SET NAMES utf8mb4;
CREATE DATABASE dara CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE dara;

CREATE TABLE empresa (
    id_empresa INT NOT NULL AUTO_INCREMENT,
    nombre_comercial VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    fecha_fundacion DATE,
    PRIMARY KEY (id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE plataforma (
    id_plataforma INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    fabricante VARCHAR(50) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_plataforma),
    CONSTRAINT ck_plataforma_tipo CHECK (tipo IN ('consola', 'pc'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE genero (
    id_genero INT NOT NULL AUTO_INCREMENT,
    nombre_genero VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (id_genero)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE videojuego (
    id_videojuego INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    fecha_lanzamiento DATE,
    precio DECIMAL(6,2) NOT NULL,
    descripcion TEXT,
    pegi ENUM('3','7','12','16','18'),
    idioma VARCHAR(50),
    id_desarrolladora INT NOT NULL,
    id_editora INT NOT NULL,
    PRIMARY KEY (id_videojuego),
    CONSTRAINT ck_videojuego_precio CHECK (precio >= 0),
    CONSTRAINT fk_videojuego_desarrolladora FOREIGN KEY (id_desarrolladora)
        REFERENCES empresa (id_empresa),
    CONSTRAINT fk_videojuego_editora FOREIGN KEY (id_editora)
        REFERENCES empresa (id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE disponible (
    id_videojuego INT NOT NULL,
    id_plataforma INT NOT NULL,
    PRIMARY KEY (id_videojuego, id_plataforma),
    CONSTRAINT fk_disponible_videojuego FOREIGN KEY (id_videojuego)
        REFERENCES videojuego (id_videojuego) ON DELETE CASCADE,
    CONSTRAINT fk_disponible_plataforma FOREIGN KEY (id_plataforma)
        REFERENCES plataforma (id_plataforma) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE pertenece (
    id_videojuego INT NOT NULL,
    id_genero INT NOT NULL,
    PRIMARY KEY (id_videojuego, id_genero),
    CONSTRAINT fk_pertenece_videojuego FOREIGN KEY (id_videojuego)
        REFERENCES videojuego (id_videojuego) ON DELETE CASCADE,
    CONSTRAINT fk_pertenece_genero FOREIGN KEY (id_genero)
        REFERENCES genero (id_genero) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE empleado (
    dni VARCHAR(9) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    tipo_contrato VARCHAR(50),
    telefono VARCHAR(20),
    PRIMARY KEY (dni)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE usuario (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL,
    dni_empleado VARCHAR(9) NULL DEFAULT NULL,
    PRIMARY KEY (id_usuario),
    CONSTRAINT fk_usuario_empleado FOREIGN KEY (dni_empleado)
        REFERENCES empleado (dni) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE compra (
    id_usuario INT NOT NULL,
    id_videojuego INT NOT NULL,
    fecha_compra DATE NOT NULL,
    precio_pagado DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (id_usuario,id_videojuego),
    CONSTRAINT ck_compra_precio CHECK (precio_pagado >= 0),
    CONSTRAINT fk_compra_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_compra_videojuego FOREIGN KEY (id_videojuego)
        REFERENCES videojuego (id_videojuego) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE resena (
    id_resena INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    id_videojuego INT NOT NULL,
    puntuacion DECIMAL(3,1) NOT NULL,
    comentario TEXT,
    fecha_resena DATE NOT NULL,
    PRIMARY KEY (id_resena),
    CONSTRAINT uq_resena_compra UNIQUE (id_usuario,id_videojuego),
    CONSTRAINT ck_resena_puntuacion CHECK (puntuacion BETWEEN 1.0 AND 5.0),
    CONSTRAINT fk_resena_compra FOREIGN KEY (id_usuario,id_videojuego)
        REFERENCES compra (id_usuario,id_videojuego) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- DATOS DE DEMOSTRACION (no son datos comerciales verificados)

start transaction;

-- ----- plataformas (las que aparecen en la web) -----
-- ids: 1 PS4, 2 PS5, 3 Xbox One, 4 Xbox Series X|S, 5 Switch, 6 PC
INSERT INTO plataforma (id_plataforma, nombre, fabricante, tipo) VALUES
  (1, 'PS4','Sony','consola'),
  (2, 'PS5','Sony','consola'),
  (3, 'Xbox One','Microsoft', 'consola'),
  (4, 'Xbox Series X|S','Microsoft','consola'),
  (5, 'Nintendo Switch','Nintendo','consola'),
  (6, 'PC','Varios','pc');

-- ----- generos (las categorias de la web: Acción y Aventura) -----
INSERT INTO genero (id_genero, nombre_genero) VALUES
  (1, 'Acción'),
  (2, 'Aventura');

-- ----- empresas (desarrolladoras / editoras de los juegos de la web) -----
INSERT INTO empresa (id_empresa, nombre_comercial, correo_electronico, telefono, fecha_fundacion) VALUES
 (1, 'Naughty Dog','contacto@naughtydog.com','111111111','1984-09-27'),
 (2, 'Sony Computer Entertainment','contacto@sony.com','222222222','1993-11-16'),
 (3, 'Rockstar Games',  'contacto@rockstargames.com','333333333', '1998-12-01'),
 (4, 'EA DICE','contacto@dice.se','444444444', '1992-10-15'),
 (5, 'Electronic Arts','contacto@ea.com','555555555', '1982-05-28'),
 (6, 'id Software','contacto@idsoftware.com','666666666', '1991-02-01'),
 (7, 'Bethesda Softworks','contacto@bethesda.net','777777777', '1986-06-28'),
 (8, 'Game Science','contacto@gamescience.com','888888888', '2014-05-01'),
 (9, 'NetEase Games','contacto@neteasegames.com','999999999', '2001-06-01'),
 (10, 'Infinity Ward','contacto@infinityward.com','101010101', '2002-05-01'),
 (11, 'Activision','contacto@activision.com','121212121', '1979-10-01'),
 (12, 'Motive Studio',NULL,NULL,NULL),
 (13, 'FromSoftware','contacto@fromsoftware.jp','141414141', '1986-11-01'),
 (14, 'Bandai Namco Entertainment','contacto@bandainamco.com','151515151', '2006-03-31');

-- ----- videojuegos -----
insert into videojuego(id_videojuego, titulo, fecha_lanzamiento, precio, descripcion, pegi, idioma, id_desarrolladora, id_editora) values
(1, 'Uncharted 4: A Thief''s End', '2016-05-10', 19.99,
 'Videojuego de acción y aventura en tercera persona. Nathan Drake, cazador de tesoros retirado, regresa al mundo de los ladrones cuando su hermano Sam, a quien creía muerto, reaparece pidiendo ayuda.',
 '16', 'Español', 1, 2),

(2, 'Grand Theft Auto VI (GTA 6)', NULL, 79.99,
 'El juego transporta a los jugadores al estado ficticio de Leonida (basado en Florida), con una version rediseñada de Vice City. Protagonizado por Lucia y Jason, un duo criminal inspirado en Bonnie y Clyde.',
 '18', 'Español', 3, 3),

(3, 'Battlefield 6', '2025-10-10', 34.99,
 'Videojuego de disparos en primera persona ambientado en un futuro cercano, con combates multijugador y personalización de equipamiento.',
 '18', 'Español', 4, 5),

(4, 'Doom Eternal', '2020-03-20', 9.89,
 'Videojuego de disparos en primera persona ambientado en un universo horroroso, donde el Doom Slayer lucha contra demonios y criaturas sobrenaturales.',
 '18', 'Español', 6, 7),

(5, 'Black Myth: Wukong', '2024-08-20', 59.99,
 'Videojuego de accion y aventura inspirado en la mitologia china, donde el jugador controla a un guerrero con habilidades sobrenaturales.',
 '16', 'Español', 8, 8),

(6, 'Call of Duty: Modern Warfare II', '2022-10-28', 69.99,
 'Thriller militar en primera persona. Una crisis global sin precedentes junto a la Fuerza Operativa 141, con el Capitan Price, Ghost y Soap.',
 '18', 'Español', 10, 11),

(7, 'Red Dead Redemption 2', '2018-10-26', 39.99,
 'Videojuego de aventura y accion ambientado en el oeste salvaje de 1899, siguiendo a Arthur Morgan, miembro de la banda de los Van der Linde.',
 '18', 'Español', 3, 3),

(8, 'Dead Space', '2023-01-27', 59.99,
 'Videojuego de terror y ciencia ficcion a bordo de la nave USG Ishimura, donde el ingeniero Isaac Clarke lucha contra horrores alienigenas.',
 '18', 'Español', 12, 5),

(9, 'Elden Ring', '2022-02-25', 49.99,
 'Videojuego de rol y aventura ambientado en el mundo ficticio de Elden Ring, donde el jugador explora un vasto universo y se enfrenta a desafios epicos.',
 '16', 'Español', 13, 14);

-- ----- generos de cada juego -----
INSERT INTO pertenece (id_videojuego, id_genero) VALUES
 (1, 1), -- Uncharted 4 -> Acción
 (2, 1), -- GTA 6 -> Acción
 (3, 1), -- Battlefield 6 -> Acción
 (4, 1), -- Doom Eternal -> Acción
 (5, 1), -- Black Myth: Wukong -> Acción
 (6, 1), -- Call of Duty: MW II -> Acción
 (7, 2), -- Red Dead Redemption 2 -> Aventura
 (8, 2), -- Dead Space -> Aventura
 (9, 2); -- Elden Ring -> Aventura

-- ----- plataformas disponibles para cada juego -----
-- ids: 1 PS4, 2 PS5, 3 Xbox One, 4 Xbox Series X|S, 5 Switch, 6 PC
INSERT INTO disponible (id_videojuego, id_plataforma) VALUES
 (1, 1), (1, 2), (1, 6),                         -- Uncharted 4 (PS4, PS5, PC)
 (2, 2), (2, 4),                                 -- GTA 6 (PS5, Xbox Series X|S)
 (3, 2), (3, 4), (3, 6),                         -- Battlefield 6 (PS5, Xbox Series X|S, PC)
 (4, 1), (4, 2), (4, 3), (4, 4), (4, 5), (4, 6),                 -- Doom Eternal (PS4, PS5, Xbox One, Xbox Series X|S, Switch, PC)
 (5, 2), (5, 4), (5, 6),                         -- Black Myth: Wukong (PS5, Xbox Series X|S, PC)
 (6, 1), (6, 2), (6, 3), (6, 4), (6, 6),         -- Call of Duty: MW II (PS4, PS5, Xbox One, Xbox Series X|S, PC)
 (7, 1), (7, 3), (7, 6),                         -- Red Dead Redemption 2 (PS4, Xbox One, PC)
 (8, 2), (8, 4), (8, 6),                         -- Dead Space (PS5, Xbox Series X|S, PC)
 (9, 1), (9, 2), (9, 3), (9, 4), (9, 6);         -- Elden Ring (PS4, PS5, Xbox One, Xbox Series X|S, PC)

-- ----- empleados de ejemplo -----
INSERT INTO empleado (dni, nombre, tipo_contrato, telefono) VALUES
 ('11111111A', 'Daymer',  'Indefinido', '600111111'),
 ('22222222B', 'Ander',   'Indefinido', '600222222'),
 ('33333333C', 'Aimar',   'Temporal',   '600333333');

-- ----- usuarios de ejemplo -----
INSERT INTO usuario (id_usuario, nombre_usuario, contrasena, correo_electronico, fecha_registro, dni_empleado) VALUES
 (1, 'Aimar_Baaasterretxea', 'CUENTA_DEMO_SIN_ACCESO', 'aimar@correo.com','2026-01-15', '11111111A'),
 (2, 'Nerea_99','CUENTA_DEMO_SIN_ACCESO', 'nerea@correo.com','2026-02-03','22222222B'),
 (3, 'PatataAritz','CUENTA_DEMO_SIN_ACCESO','aritz@correo.com', '2026-03-20','11111111A');

-- ----- compras de ejemplo -----
INSERT INTO compra (id_usuario, id_videojuego, fecha_compra, precio_pagado) VALUES
 (1, 1, '2026-06-01', 19.99), -- compra de ejemplo
 (2, 5, '2026-06-05', 59.99), -- Nerea_99 compra Black Myth: Wukong
 (3, 5, '2026-06-07', 59.99); -- PatataAritz compra Black Myth: Wukong

-- ----- reseñas de ejemplo (puntuacion entre 1.0 y 5.0) -----
INSERT INTO resena (id_usuario, id_videojuego, puntuacion, comentario, fecha_resena) VALUES
 (1, 1, 5.0, 'Una aventura muy entretenida.', '2026-06-10'),
 (2, 5, 4.5, 'Lo compre por recomendacion de un amigo, esta demasiado bien.', '2026-06-12');


-- ====================================================================
-- Datos adicionales ficticios para practicar consultas.
insert into compra (id_usuario,id_videojuego,fecha_compra,precio_pagado) values
 (1,5,'2026-06-15',59.99), (1,7,'2026-07-01',29.99),
 (2,1,'2026-07-02',19.99), (2,4,'2026-07-03',9.89),
 (3,7,'2026-08-01',39.99), (3,9,'2026-08-02',49.99);
insert into resena (id_usuario,id_videojuego,puntuacion,comentario,fecha_resena) values
 (1,5,4.0,'Muy entretenido.','2026-06-16'),
 (2,1,4.5,'Buena historia.','2026-07-04'),
 (3,7,5.0,'Gran aventura.','2026-08-03');


commit;

-- COMPROBACION FINAL
SHOW TABLES;
SELECT 'empresa' AS tabla, COUNT(*) AS registros FROM empresa
UNION ALL SELECT 'plataforma', COUNT(*) FROM plataforma
UNION ALL SELECT 'genero', COUNT(*) FROM genero
UNION ALL SELECT 'videojuego', COUNT(*) FROM videojuego
UNION ALL SELECT 'disponible', COUNT(*) FROM disponible
UNION ALL SELECT 'pertenece', COUNT(*) FROM pertenece
UNION ALL SELECT 'empleado', COUNT(*) FROM empleado
UNION ALL SELECT 'usuario', COUNT(*) FROM usuario
UNION ALL SELECT 'compra', COUNT(*) FROM compra
UNION ALL SELECT 'resena', COUNT(*) FROM resena;

SELECT id_videojuego, titulo, precio, pegi
FROM videojuego ORDER BY precio ASC;
