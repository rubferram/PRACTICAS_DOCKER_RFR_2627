-- Insert departments
INSERT INTO Departments (deptNo, name, location)
VALUES
(10, 'IT', 'Valencia'),
(20, 'HR', 'Madrid'),
(30, 'Sales', 'Barcelona');

-- Insert employees
INSERT INTO Employees
(name, surname1, surname2, phone, job, email, deptNo)
VALUES
('John', 'Smith', 'Brown', '600123456', 'Developer', 'john@email.com', 10),
('Mary', 'Jones', 'White', '600654321', 'HR Manager', 'mary@email.com', 20),
('Peter', 'Wilson', 'Green', '600987654', 'Salesperson', 'peter@email.com', 30);