SELECT 
    p.Id_pasajero,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    r.Asiento
FROM Pasajeros p
INNER JOIN Reservas r ON p.Id_pasajero = r.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
ORDER BY p.Id_pasajero;


-- 2.	Listar todas las reservas con el nombre del pasajero y los datos del vuelo.
SELECT
    r.Id_reserva,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    r.Asiento
FROM Reservas r
INNER JOIN Pasajeros p ON r.Id_pasajero = p.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
ORDER BY r.Id_reserva;

-- 3.	Mostrar todos los vuelos y, si existe, el avión asignado.
SELECT
    v.Id_vuelo,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    a.Modelo AS Avion_modelo,
    a.Aerolinea AS Avion_aerolinea,
    a.Capacidad AS Avion_capacidad
FROM Vuelos v
LEFT JOIN Aviones a ON v.Id_avion = a.Id_avion
ORDER BY v.Id_vuelo;

-- 4.	Mostrar todos los empleados y los vuelos que han gestionado (aunque algún empleado no tenga vuelos asignados). 
SELECT
    e.Id_empleado,
    e.Nombre_empleado,
    e.Apellido_empleado,
    e.Cargo,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada
FROM Empleados e
LEFT JOIN Vuelos v ON e.Id_empleado = v.Id_empleado
ORDER BY e.Id_empleado;

-- 5.	Listar todos los pasajeros junto con el vuelo que tomaron y el avión correspondiente. 
SELECT
    p.Id_pasajero,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    a.Modelo AS Avion_modelo,
    a.Aerolinea AS Avion_aerolinea,
    a.Capacidad AS Avion_capacidad,
    r.Asiento
FROM Pasajeros p
INNER JOIN Reservas r ON p.Id_pasajero = r.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
INNER JOIN Aviones a ON v.Id_avion = a.Id_avion
ORDER BY p.Id_pasajero;

-- 6.	Mostrar qué empleados no tienen vuelos asignados. 
SELECT
    e.Id_empleado,
    e.Nombre_empleado,
    e.Apellido_empleado,
    e.Cargo
FROM Empleados e
LEFT JOIN Vuelos v ON e.Id_empleado = v.Id_empleado
WHERE v.Id_vuelo IS NULL
ORDER BY e.Id_empleado;

-- 7.	Mostrar la reserva más reciente con el pasajero y el vuelo.
SELECT TOP 1
    r.Id_reserva,
    r.Fecha_reserva,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    r.Asiento
FROM Reservas r
INNER JOIN Pasajeros p ON r.Id_pasajero = p.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
ORDER BY r.Fecha_reserva DESC;

-- 1.	Obtener el número de pasajeros por nacionalidad.
SELECT
    Nacionalidad,
    COUNT(*) AS Numero_pasajeros
FROM Pasajeros
GROUP BY Nacionalidad
ORDER BY Numero_pasajeros DESC;

-- 2.	Ordenar vuelos por fecha de salida (de la más antigua a la más reciente).
SELECT
    v.Id_vuelo,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    COUNT(r.Id_reserva) AS Numero_pasajeros
FROM Vuelos v
LEFT JOIN Reservas r ON v.Id_vuelo = r.Id_vuelo
GROUP BY
    v.Id_vuelo,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida
ORDER BY v.Fecha_salida ASC;

-- 3.	Ordenar empleados por fecha de contratación. 
SELECT
    e.Id_empleado,
    e.Nombre_empleado,
    e.Apellido_empleado,
    e.Cargo,
    e.Fecha_contratacion,
    COUNT(v.Id_vuelo) AS Numero_vuelos
FROM Empleados e
LEFT JOIN Vuelos v ON e.Id_empleado = v.Id_empleado
GROUP BY
    e.Id_empleado,
    e.Nombre_empleado,
    e.Apellido_empleado,
    e.Cargo,
    e.Fecha_contratacion
ORDER BY e.Fecha_contratacion ASC;

-- 4.	Mostrar los 5 aviones con mayor capacidad. 
SELECT TOP 5
    Id_avion,
    Modelo,
    Aerolinea,
    Capacidad
FROM Aviones
ORDER BY Capacidad DESC;

-- 5.	Pasajeros mayores de 60 años, ordenados por destino del vuelo.
SELECT
    p.Id_pasajero,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    p.Edad_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    v.Fecha_salida,
    v.Fecha_llegada,
    r.Asiento
FROM Pasajeros p
INNER JOIN Reservas r ON p.Id_pasajero = r.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
WHERE p.Edad_pasajero > 60
ORDER BY v.Destino ASC;

-- 1.	Obtener todas las reservas realizadas durante el año 2025, mostrando el pasajero, el vuelo y el asiento reservado. Ordena por apellido del pasajero
SELECT
    r.Id_reserva,
    p.Nombre_pasajero,
    p.Apellido_pasajero,
    v.Numero_vuelo,
    v.Origen,
    v.Destino,
    r.Asiento,
    r.Fecha_reserva
FROM Reservas r
INNER JOIN Pasajeros p ON r.Id_pasajero = p.Id_pasajero
INNER JOIN Vuelos v ON r.Id_vuelo = v.Id_vuelo
WHERE YEAR(r.Fecha_reserva) = 2025
ORDER BY p.Apellido_pasajero ASC;

