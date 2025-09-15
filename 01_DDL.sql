
-- =============================
-- Archivo: 01_DDL.sql
-- Definición de tablas para el portafolio estilo Matrix
-- =============================

DROP TABLE IF EXISTS visitas CASCADE;
DROP TABLE IF EXISTS secciones CASCADE;
DROP TABLE IF EXISTS proyectos CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    rol VARCHAR(30) NOT NULL
);

CREATE TABLE proyectos (
    id_proyecto SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT,
    fecha_creacion DATE DEFAULT CURRENT_DATE,
    usuario_id INT NOT NULL REFERENCES usuarios(id_usuario)
);

CREATE TABLE secciones (
    id_seccion SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contenido TEXT,
    proyecto_id INT NOT NULL REFERENCES proyectos(id_proyecto)
);

CREATE TABLE visitas (
    id_visita SERIAL PRIMARY KEY,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip VARCHAR(45),
    proyecto_id INT NOT NULL REFERENCES proyectos(id_proyecto)
);
