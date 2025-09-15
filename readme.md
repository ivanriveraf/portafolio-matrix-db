# Portafolio Estilo Matrix - Gestión de Bases de Datos Relacionales

##  Descripción
Este proyecto corresponde al desarrollo de un portafolio personal ya mostrado en el modulo 1,2 y 3 con estética inspirada en *Matrix*, integrando conceptos de bases de datos relacionales con PostgreSQL.  
Se implementa un modelo de datos con entidades como **Usuarios, Proyectos, Secciones y Visitas**, mostrando las relaciones entre ellas.

##  Estructura del Repositorio
📁 portafolio-matrix-db
├── 01_DDL.sql # Definición de tablas (DDL)
├── 02_DML.sql # Inserciones, actualizaciones y eliminaciones (DML)
├── 03_consultas.sql # Consultas SQL de ejemplo
├── ER_diagram.png # Imagen del diagrama ER
├── Portafolio_Matrix.docx # Informe en Word
└── README.md # Explicación del proyecto


##  Instrucciones de Uso
1. Clonar el repositorio:
   ```bash
   git clone https://github.com/ivanriveraf/portafolio-matrix-db.git
   cd portafolio-matrix-db

2. Crear base de datos en PostgreSQL:

CREATE DATABASE portafolio_matrix;

3. Ejecutar los scripts en orden: 

\i 01_DDL.sql
\i 02_DML.sql
\i 03_consultas.sql

## Ejemplos de Consultas

Obtener todos los proyectos de un usuario específico:

SELECT p.titulo, p.descripcion, p.fecha_creacion
FROM proyectos p
JOIN usuarios u ON p.usuario_id = u.id_usuario
WHERE u.nombre = 'Iván Rivera';

Contar cuantas visitas hay por proyecto:

SELECT p.titulo, COUNT(v.id_visita) AS total_visitas
FROM proyectos p
LEFT JOIN visitas v ON p.id_proyecto = v.proyecto_id
GROUP BY p.titulo;


## Autor:
Ivan Rivera 
Curso: Desarrollo Fullstack Javascript
Profesor: Néstor Ribero