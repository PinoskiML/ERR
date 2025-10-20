CREATE TABLE Concesionario (
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    ciudad VARCHAR(50),
    telefono VARCHAR(15)
);

CREATE TABLE Coches (
    id INT PRIMARY KEY,
    marca VARCHAR(30),
    modelo VARCHAR(30),
    año INT,
    precio DECIMAL(10,2),
    concesionario_id INT,
    FOREIGN KEY (concesionario_id) REFERENCES Concesionario(id)
);

INSERT INTO Concesionario VALUES
(1, 'AutoMax', 'Madrid', '912345678'),
(2, 'CarPremium', 'Barcelona', '934567890'),
(3, 'MotorExpress', 'Valencia', '962345678'),
(4, 'AutoElite', 'Sevilla', '954567890'),
(5, 'VehíStar', 'Bilbao', '944567890');

INSERT INTO Coches VALUES
(1, 'Toyota', 'Corolla', 2022, 25000.00, 1),
(2, 'Ford', 'Focus', 2021, 22500.00, 1),
(3, 'Volkswagen', 'Golf', 2023, 28000.00, 2),
(4, 'BMW', 'Serie 3', 2022, 45000.00, 2),
(5, 'Mercedes', 'Clase A', 2023, 40000.00, 3),
(6, 'Audi', 'A4', 2022, 42000.00, 3),
(7, 'Seat', 'Ibiza', 2021, 19000.00, 4),
(8, 'Renault', 'Clio', 2022, 18500.00, 4),
(9, 'Hyundai', 'Tucson', 2023, 30000.00, 5),
(10, 'Kia', 'Sportage', 2022, 29500.00, 5);

SELECT c.marca, c.modelo, co.nombre AS concesionario
FROM Coches c
JOIN Concesionario co ON c.concesionario_id = co.id;

-- CONCAT
SELECT 
    CONCAT(c.marca, ' ', c.modelo, ' (', c.año, ')') AS vehiculo,
    co.nombre AS concesionario,
    co.ciudad
FROM Coches c
JOIN Concesionario co ON c.concesionario_id = co.id;

--  FORMAT
SELECT 
    c.marca,
    c.modelo,
    FORMAT(c.precio, 2, 'es_ES') AS precio_formateado,
    co.nombre
FROM Coches c
JOIN Concesionario co ON c.concesionario_id = co.id;

-- LIMIT
SELECT 
    c.marca,
    c.modelo,
    c.año,
    co.nombre
FROM Coches c
JOIN Concesionario co ON c.concesionario_id = co.id
ORDER BY c.precio DESC
LIMIT 3;