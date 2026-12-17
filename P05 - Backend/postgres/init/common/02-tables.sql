-- Recuperar los nombres de los usuarios y la base de datos.
\getenv app_user POSTGRES_APP_USER
\getenv admin_user POSTGRES_USER
\getenv db_name POSTGRES_DB

-- Create Departments table
CREATE TABLE IF NOT EXISTS Departments (
    deptNo INT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(100)
);

-- Create Employees table
CREATE TABLE IF NOT EXISTS Employees (
    employeeId INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50),
    surname1 VARCHAR(50),
    surname2 VARCHAR(50),
    phone VARCHAR(20),
    job VARCHAR(50),
    email VARCHAR(100),
    deptNo INT,
    CONSTRAINT fk_department
        FOREIGN KEY (deptNo)
        REFERENCES Departments(deptNo)
);

-- Permitir la conexión a la base de datos.
GRANT CONNECT ON DATABASE :"db_name"
TO :"app_user";

-- Permitir utilizar el esquema public.
GRANT USAGE ON SCHEMA public
TO :"app_user";

-- Permisos sobre las tablas existentes.
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO :"app_user";

-- Permisos sobre las secuencias.
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO :"app_user";

-- Permisos por defecto para futuras tablas.
ALTER DEFAULT PRIVILEGES
FOR ROLE :"admin_user"
IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLES TO :"app_user";

-- Permisos por defecto para futuras secuencias.
ALTER DEFAULT PRIVILEGES
FOR ROLE :"admin_user"
IN SCHEMA public
GRANT USAGE, SELECT
ON SEQUENCES TO :"app_user";