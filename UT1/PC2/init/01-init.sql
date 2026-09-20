-- ==========================================================
-- Usuario empleado por los alumnos
-- ==========================================================

CREATE ROLE alumno
    WITH LOGIN
    PASSWORD 'BD_UT1_2026';

-- Limita las sesiones de este usuario a modo de seguridad.
ALTER ROLE alumno CONNECTION LIMIT 60;

-- Todas sus nuevas transacciones serán de solo lectura.
ALTER ROLE alumno SET default_transaction_read_only = on;


-- ==========================================================
-- Tablas de ejemplo
-- ==========================================================

CREATE TABLE clientes (
    id_cliente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE productos (
    id_producto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(8,2) NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id_cliente),
    id_producto INTEGER NOT NULL REFERENCES productos(id_producto),
    cantidad INTEGER NOT NULL
);


-- ==========================================================
-- Algunos datos para que puedan observar las tablas
-- ==========================================================

INSERT INTO clientes (nombre, ciudad) VALUES
('Ana García', 'Lorca'),
('Carlos Martínez', 'Murcia'),
('Lucía Sánchez', 'Águilas');

INSERT INTO productos (nombre, precio) VALUES
('Teclado', 29.95),
('Ratón', 19.50),
('Monitor', 189.00);

INSERT INTO pedidos (id_cliente, id_producto, cantidad) VALUES
(1, 1, 1),
(1, 3, 1),
(2, 2, 2),
(3, 1, 1);


-- ==========================================================
-- Permisos
-- ==========================================================

-- Nadie que use este usuario puede crear objetos.
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM alumno;

-- Puede conectarse a esta base de datos.
GRANT CONNECT ON DATABASE bd_ut1 TO alumno;

-- Puede ver y utilizar el esquema.
GRANT USAGE ON SCHEMA public TO alumno;

-- Puede consultar las tablas.
GRANT SELECT ON ALL TABLES IN SCHEMA public TO alumno;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO alumno;

-- Si posteriormente el profesor añade tablas,
-- el usuario alumno tendrá automáticamente SELECT.
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO alumno;