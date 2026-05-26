# 📚 Sistema de Gestión de Biblioteca - PostgreSQL

## 📖 Descripción del Proyecto

Este proyecto consiste en el diseño, normalización e implementación de una base de datos relacional para un Sistema de Gestión de Biblioteca utilizando PostgreSQL.

La base de datos fue desarrollada para administrar información relacionada con:

- Libros
- Autores
- Categorías
- Editoriales
- Usuarios
- Préstamos
- Detalle de préstamos

El sistema aplica normalización hasta la Tercera Forma Normal (3FN) para garantizar la integridad de los datos, eliminar redundancias y mejorar la eficiencia de la base de datos.

---

# 🎯 Objetivo General

Diseñar e implementar una base de datos relacional normalizada utilizando PostgreSQL para gestionar eficientemente las operaciones e información de una biblioteca.

---

# ✅ Funcionalidades

- Gestión de libros
- Gestión de autores
- Gestión de categorías
- Gestión de editoriales
- Gestión de usuarios
- Registro de préstamos
- Gestión de detalle de préstamos
- Consultas SQL utilizando JOIN y GROUP BY
- Integridad referencial mediante Primary Keys y Foreign Keys

---

# 🛠 Tecnologías Utilizadas

| Tecnología | Descripción |
|---|---|
| PostgreSQL | Sistema gestor de bases de datos relacional |
| pgAdmin 4 | Herramienta de administración de bases de datos |
| Git | Sistema de control de versiones |
| GitHub | Plataforma de alojamiento de repositorios |
| SQL | Lenguaje de consultas para bases de datos |

---

# 🗂 Estructura de la Base de Datos

La base de datos contiene las siguientes tablas:

| Tabla | Descripción |
|---|---|
| authors | Almacena información de autores |
| categories | Almacena categorías de libros |
| publishers | Almacena información de editoriales |
| books | Almacena información de libros |
| users | Almacena información de usuarios |
| loans | Almacena registros de préstamos |
| loan_details | Almacena el detalle de cada préstamo |

---

# 🔗 Relaciones

- Un autor puede tener muchos libros.
- Una categoría puede contener muchos libros.
- Una editorial puede publicar muchos libros.
- Un usuario puede realizar muchos préstamos.
- Un préstamo puede contener muchos libros.
- Un libro puede aparecer en muchos detalles de préstamo.

---

# 🧩 Normalización de la Base de Datos

La base de datos fue normalizada siguiendo las siguientes etapas:

## Primera Forma Normal (1FN)

- Valores atómicos.
- No existen grupos repetitivos.

## Segunda Forma Normal (2FN)

- Eliminación de dependencias parciales.

## Tercera Forma Normal (3FN)

- Eliminación de dependencias transitivas.

---

# 🗄 Operaciones SQL Principales

## Creación de la Base de Datos

```sql
CREATE DATABASE library_db;
