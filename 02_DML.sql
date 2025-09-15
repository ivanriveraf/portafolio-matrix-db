
-- =============================
-- Archivo: 02_DML.sql
-- Inserciones, actualizaciones y eliminaciones
-- =============================

-- INSERTS
INSERT INTO usuarios (nombre, email, rol) VALUES
('Iván Rivera', 'ivan@matrix.com', 'admin'),
('Neo', 'neo@matrix.com', 'usuario'),
('Trinity', 'trinity@matrix.com', 'usuario');

INSERT INTO proyectos (titulo, descripcion, usuario_id) VALUES
('Portafolio Matrix', 'Proyecto personal con diseño estilo Matrix', 1),
('Simulación de Códigos', 'Animación con letras verdes cayendo', 2);

INSERT INTO secciones (nombre, contenido, proyecto_id) VALUES
('Inicio', 'Bienvenida al portafolio estilo Matrix', 1),
('Proyectos', 'Listado de proyectos realizados', 1),
('Contacto', 'Formulario de contacto', 1);

-- UPDATE
UPDATE usuarios
SET email = 'ivan.rivera@matrix.com'
WHERE id_usuario = 1;

-- DELETE
DELETE FROM visitas
WHERE ip = '127.0.0.1';
