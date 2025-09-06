-- Crear la base de datos
CREATE DATABASE Aeropuerto;
GO

USE Aeropuerto;
GO

-- tabla de pasajeros
CREATE TABLE Pasajeros (
    Id_pasajero INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_pasajero VARCHAR(50) NOT NULL,
    Apellido_pasajero VARCHAR(50) NOT NULL,
    Pasaporte VARCHAR(20) UNIQUE NOT NULL,
    Nacionalidad VARCHAR(50) NOT NULL,
    Telefono_pasajero INT,
    Edad_pasajero INT CHECK (Edad_pasajero >= 0)
);

-- tabla de avion
CREATE TABLE Aviones (
    Id_avion INT IDENTITY(1,1) PRIMARY KEY,
    Modelo VARCHAR(50) NOT NULL,
    Capacidad INT CHECK (Capacidad > 0),
    Aerolinea VARCHAR(50) NOT NULL
);

-- tabla vuelos
CREATE TABLE Vuelos (
    Id_vuelo INT IDENTITY(1,1) PRIMARY KEY,
    Numero_vuelo VARCHAR(20) NOT NULL UNIQUE,
    Origen VARCHAR(50) NOT NULL,
    Destino VARCHAR(50) NOT NULL,
    Fecha_salida DATE NOT NULL,
    Fecha_llegada DATE NOT NULL,
    Id_avion INT NOT NULL,
    FOREIGN KEY (Id_avion) REFERENCES Aviones(Id_avion)
);

-- tabla reservas
CREATE TABLE Reservas (
    Id_reserva INT IDENTITY(1,1) PRIMARY KEY,
    Id_pasajero INT NOT NULL,
    Id_vuelo INT NOT NULL,
    Fecha_reserva DATE NOT NULL,
    Asiento VARCHAR(10) NOT NULL,
    FOREIGN KEY (Id_pasajero) REFERENCES Pasajeros(Id_pasajero),
    FOREIGN KEY (Id_vuelo) REFERENCES Vuelos(Id_vuelo)
);

-- tabla Empleado
CREATE TABLE Empleados (
    Id_empleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_empleado VARCHAR(50) NOT NULL,
    Apellido_empleado VARCHAR(50) NOT NULL,
    Cargo VARCHAR(50) NOT NULL,
    Fecha_contratacion DATE NOT NULL,
    Salario DECIMAL(10,2) CHECK (Salario >= 0)
);