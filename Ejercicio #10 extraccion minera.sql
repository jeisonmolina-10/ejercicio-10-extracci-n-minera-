CREATE DATABASE mineria;
USE mineria;

CREATE TABLE YACIMIENTO (
    id_yacimiento INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    ubicacion VARCHAR(150),
    extension_hectareas DECIMAL(10,2),
    metodo_explotacion VARCHAR(50),
    fecha_inicio DATE,
    reservas_estimadas DECIMAL(10,2),
    vida_util INT,
    estado VARCHAR(50)
);

CREATE TABLE ZONA (
    id_zona INT PRIMARY KEY AUTO_INCREMENT,
    id_yacimiento INT,
    coordenadas VARCHAR(100),
    profundidad DECIMAL(10,2),
    tipo_roca VARCHAR(50),
    concentracion_mineral DECIMAL(5,2),
    estado_avance VARCHAR(50),
    condiciones_geologicas TEXT,
    FOREIGN KEY (id_yacimiento) REFERENCES YACIMIENTO(id_yacimiento)
);

CREATE TABLE EMPLEADO (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombres VARCHAR(100),
    apellidos VARCHAR(100),
    documento VARCHAR(50),
    fecha_nacimiento DATE,
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    cargo VARCHAR(50),
    especialidad VARCHAR(50),
    fecha_contratacion DATE
);

CREATE TABLE MAQUINARIA (
    id_maquinaria INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(50),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    capacidad DECIMAL(10,2),
    anio_fabricacion INT,
    horas_uso INT,
    consumo_combustible DECIMAL(10,2),
    ubicacion VARCHAR(100),
    estado VARCHAR(50)
);

CREATE TABLE EXTRACCION (
    id_extraccion INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE,
    turno VARCHAR(20),
    id_zona INT,
    tipo_mineral VARCHAR(50),
    cantidad DECIMAL(10,2),
    ley_mineral DECIMAL(5,2),
    horas_trabajadas DECIMAL(5,2),
    observaciones TEXT,
    FOREIGN KEY (id_zona) REFERENCES ZONA(id_zona)
);

CREATE TABLE EXTRACCION_EMPLEADO (
    id_extraccion INT,
    id_empleado INT,
    PRIMARY KEY (id_extraccion, id_empleado),
    FOREIGN KEY (id_extraccion) REFERENCES EXTRACCION(id_extraccion),
    FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE EXTRACCION_MAQUINARIA (
    id_extraccion INT,
    id_maquinaria INT,
    PRIMARY KEY (id_extraccion, id_maquinaria),
    FOREIGN KEY (id_extraccion) REFERENCES EXTRACCION(id_extraccion),
    FOREIGN KEY (id_maquinaria) REFERENCES MAQUINARIA(id_maquinaria)
);

#Registros

INSERT INTO YACIMIENTO (nombre, ubicacion, extension_hectareas, metodo_explotacion, fecha_inicio, reservas_estimadas, vida_util, estado) VALUES
('Mina la miel', 'Antioquia', 2000, 'Cielo Abierto', '2024-03-10', 500000, 20, 'Activa'),
('Mina el sol', 'Chocó', 9300, 'Subterráneo', '2014-07-22', 800000, 25, 'Activa');

select * FROM yacimiento; 

INSERT INTO ZONA (id_yacimiento, coordenadas, profundidad, tipo_roca, concentracion_mineral, estado_avance, condiciones_geologicas) VALUES
(1, '9.56,-89.56', 200, 'Roca dura', 3.5, 'En proceso', 'Estable'),
(2, '8.09,-76.88', 350, 'Roca blanda', 1.8, 'Avanzado', 'Húmedo');

select * from zona;

INSERT INTO EMPLEADO (nombres, apellidos, documento, fecha_nacimiento, direccion, telefono, cargo, especialidad, fecha_contratacion) VALUES
('Carlos', 'Ramirez', '98675342', '1978-05-10', 'Medellín', '3001234567', 'Ingeniero de Minas', 'Minería', '2020-01-15'),
('Ana', 'laverde', '87654321', '1988-09-20', 'Bello', '3019876543', 'Técnico en Explosivos', 'Explosivos', '2019-07-10'),
('Enrique', 'Martinez', '11223344', '1992-03-12', 'envigado', '3024567890', 'Geólogo', 'Geología', '2021-05-01');

select * from empleado;

INSERT INTO MAQUINARIA (tipo, marca, modelo, capacidad, anio_fabricacion, horas_uso, consumo_combustible, ubicacion, estado) VALUES
('Excavadora', 'Caterpillar', '320D', 30, 2018, 6000, 15, 'Zona 8', 'Operativa'),
('Volquete', 'Kenwort', 'T800', 60, 2020, 3000, 25, 'Zona 9', 'Operativa');

select * from maquinaria;

INSERT INTO EXTRACCION (fecha, turno, id_zona, tipo_mineral, cantidad, ley_mineral, horas_trabajadas, observaciones) VALUES
('2004-02-15', 'noche', 1, 'Oro', 120, 2.5, 8, 'Operación normal');

select * from extraccion;

#consultas 

SELECT * FROM ZONA
WHERE id_yacimiento = 1;

SELECT * FROM ZONA
WHERE concentracion_mineral >= 3.5;

SELECT * FROM EXTRACCION
WHERE tipo_mineral = 'Oro'
AND fecha = '2004-02-15';

SELECT * FROM MAQUINARIA
WHERE tipo NOT IN ('Excavadora', 'Volquete');

SELECT * FROM EXTRACCION
WHERE MONTH(fecha) = 1
AND YEAR(fecha) = 20004;

SELECT * FROM EMPLEADO
WHERE cargo IN ('Geólogo', 'Ingeniero de Minas', 'Técnico en Explosivos');

SELECT * FROM YACIMIENTO
WHERE nombre LIKE '%oro%'
   OR estado LIKE '%alta ley%';






