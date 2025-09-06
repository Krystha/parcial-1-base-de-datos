INSERT INTO Pasajeros (Nombre_pasajero, Apellido_pasajero, Pasaporte, Nacionalidad, Telefono_pasajero, Edad_pasajero)
VALUES
('Carlos', 'Ramírez', 'P10001', 'Guatemalteca', 5551111, 30),
('María', 'López', 'P10002', 'Mexicana', 5552222, 25),
('Ana', 'Martínez', 'P10003', 'Salvadoreña', 5553333, 40),
('Luis', 'González', 'P10004', 'Hondureña', 5554444, 35),
('Sofía', 'Hernández', 'P10005', 'Colombiana', 5555555, 28),
('Pedro', 'Castillo', 'P10006', 'Costarricense', 5556666, 32),
('Elena', 'Morales', 'P10007', 'Panameña', 5557777, 29),
('Jorge', 'Pérez', 'P10008', 'Española', 5558888, 45),
('Lucía', 'Vargas', 'P10009', 'Argentina', 5559999, 22),
('Diego', 'Fernández', 'P10010', 'Chilena', 5550000, 38);

-- informacion de aviones
INSERT INTO Aviones (Modelo, Capacidad, Aerolinea)
VALUES
('Boeing 737', 180, 'Avianca'),
('Airbus A320', 160, 'Latam'),
('Embraer E190', 100, 'Copa Airlines'),
('Boeing 787', 250, 'Iberia'),
('Airbus A350', 300, 'American Airlines'),
('Boeing 777', 350, 'United Airlines'),
('Bombardier CRJ900', 90, 'Delta'),
('Airbus A220', 120, 'Air Canada'),
('Boeing 767', 270, 'KLM'),
('McDonnell Douglas MD-83', 150, 'Alitalia');

-- informacion de aviones
INSERT INTO Vuelos (Numero_vuelo, Origen, Destino, Fecha_salida, Fecha_llegada, Id_avion)
VALUES
('AV101', 'Ciudad de Guatemala', 'México DF', '2025-09-10', '2025-09-10', 1),
('LA202', 'Bogotá', 'Lima', '2025-09-11', '2025-09-11', 2),
('CM303', 'Panamá', 'San José', '2025-09-12', '2025-09-12', 3),
('IB404', 'Madrid', 'Guatemala', '2025-09-13', '2025-09-13', 4),
('AA505', 'Miami', 'Guatemala', '2025-09-14', '2025-09-14', 5),
('UA606', 'Houston', 'Guatemala', '2025-09-15', '2025-09-15', 6),
('DL707', 'Atlanta', 'Bogotá', '2025-09-16', '2025-09-16', 7),
('AC808', 'Toronto', 'Cancún', '2025-09-17', '2025-09-17', 8),
('KL909', 'Ámsterdam', 'Guatemala', '2025-09-18', '2025-09-18', 9),
('AZ010', 'Roma', 'Madrid', '2025-09-19', '2025-09-19', 10);

-- informacion de vuelos
INSERT INTO Vuelos (Numero_vuelo, Origen, Destino, Fecha_salida, Fecha_llegada, Id_avion)
VALUES
('AV101', 'Ciudad de Guatemala', 'México DF', '2025-09-10', '2025-09-10', 1),
('LA202', 'Bogotá', 'Lima', '2025-09-11', '2025-09-11', 2),
('CM303', 'Panamá', 'San José', '2025-09-12', '2025-09-12', 3),
('IB404', 'Madrid', 'Guatemala', '2025-09-13', '2025-09-13', 4),
('AA505', 'Miami', 'Guatemala', '2025-09-14', '2025-09-14', 5),
('UA606', 'Houston', 'Guatemala', '2025-09-15', '2025-09-15', 6),
('DL707', 'Atlanta', 'Bogotá', '2025-09-16', '2025-09-16', 7),
('AC808', 'Toronto', 'Cancún', '2025-09-17', '2025-09-17', 8),
('KL909', 'Ámsterdam', 'Guatemala', '2025-09-18', '2025-09-18', 9),
('AZ010', 'Roma', 'Madrid', '2025-09-19', '2025-09-19', 10);

-- reservas
INSERT INTO Reservas (Id_pasajero, Id_vuelo, Fecha_reserva, Asiento)
VALUES
(1, 1, '2025-09-01', '12A'),
(2, 2, '2025-09-02', '14B'),
(3, 3, '2025-09-03', '08C'),
(4, 4, '2025-09-04', '22D'),
(5, 5, '2025-09-05', '10E'),
(6, 6, '2025-09-06', '05F'),
(7, 7, '2025-09-07', '18A'),
(8, 8, '2025-09-08', '02B'),
(9, 9, '2025-09-09', '07C'),
(10, 10, '2025-09-10', '15D');

-- Empleados
INSERT INTO Empleados (Nombre_empleado, Apellido_empleado, Cargo, Fecha_contratacion, Salario)
VALUES
('Ricardo', 'Mendoza', 'Piloto', '2020-05-10', 25000.00),
('Laura', 'García', 'Azafata', '2021-03-15', 12000.00),
('Andrés', 'Ruiz', 'Mecánico', '2019-08-20', 15000.00),
('Patricia', 'Santos', 'Controlador aéreo', '2018-06-01', 30000.00),
('Miguel', 'Hernández', 'Piloto', '2022-01-12', 22000.00),
('Verónica', 'Jiménez', 'Azafata', '2020-09-25', 12500.00),
('Daniel', 'Pérez', 'Seguridad', '2021-07-18', 10000.00),
('Claudia', 'Torres', 'Mecánico', '2017-11-05', 15500.00),
('Héctor', 'López', 'Piloto', '2019-02-14', 24000.00),
('Gabriela', 'Martínez', 'Administradora', '2016-04-22', 18000.00);


-- modificacion de Asientos
UPDATE Reservas
SET Asiento = '15A'
WHERE Id_reserva = 1;

-- Cambiar asiento de la reserva con Id_reserva = 2
UPDATE Reservas
SET Asiento = '16B'
WHERE Id_reserva = 2;

-- Cambiar asiento de la reserva con Id_reserva = 3
UPDATE Reservas
SET Asiento = '17C'
WHERE Id_reserva = 3;

-- Cambiar asiento de la reserva con Id_reserva = 4
UPDATE Reservas
SET Asiento = '18D'
WHERE Id_reserva = 4;

-- Cambiar asiento de la reserva con Id_reserva = 5
UPDATE Reservas
SET Asiento = '19E'
WHERE Id_reserva = 5;
