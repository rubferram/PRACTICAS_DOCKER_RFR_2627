-- Create Departments table
CREATE TABLE Departments (
    deptNo INT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(100)
);

-- Create Employees table
CREATE TABLE Employees (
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