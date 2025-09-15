
-- =============================
-- Archivo: 03_consultas.sql
-- Consultas de ejemplo
-- =============================

-- Obtener todos los proyectos de un usuario específico (ej: Iván Rivera)
SELECT p.titulo, p.descripcion, p.fecha_creacion
FROM proyectos p
JOIN usuarios u ON p.usuario_id = u.id_usuario
WHERE u.nombre = 'Iván Rivera';

-- Obtener todas las secciones de un proyecto
SELECT s.nombre, s.contenido
FROM secciones s
JOIN proyectos p ON s.proyecto_id = p.id_proyecto
WHERE p.titulo = 'Portafolio Matrix';

-- Contar visitas por proyecto
SELECT p.titulo, COUNT(v.id_visita) AS total_visitas
FROM proyectos p
LEFT JOIN visitas v ON p.id_proyecto = v.proyecto_id
GROUP BY p.titulo;

-- Listar usuarios y sus roles
SELECT nombre, rol FROM usuarios;
