--------insert data
insert into tblProductores (Nombre,Pais)
values
('Warner Bros', 'Estados Unidos'),
('Universal Pictures', 'Estados Unidos'),
('Paramount Pictures', 'Estados Unidos'),
('20th Century Studios', 'Estados Unidos'),
('Sony Pictures', 'Estados Unidos'),
('Lionsgate', 'Estados Unidos'),
('Metro-Goldwyn-Mayer', 'Estados Unidos'),
('DreamWorks Pictures', 'Estados Unidos'),
('Pixar Animation Studios', 'Estados Unidos'),
('Studio Ghibli', 'Japón'),
('Toei Animation', 'Japón'),
('Canal+', 'Francia'),
('Gaumont', 'Francia'),
('RTVE Cine', 'España'),
('Caracol Televisión', 'Colombia');

select * from tblProductores

insert into tblPeliculas
(Titulo, DuracionMins, AnioEstreno, Estado, Id_Productor)
values
('El Padrino', 175, 1972, 1, 1),
('El Padrino II', 202, 1974, 1, 1),
('El Caballero Oscuro', 152, 2008, 1, 2),
('Titanic', 195, 1997, 1, 3),
('Avatar', 162, 2009, 1, 3),
('Avengers: Endgame', 181, 2019, 1, 4),
('Jurassic Park', 127, 1993, 1, 5),
('Matrix', 136, 1999, 1, 6),
('Forrest Gump', 142, 1994, 1, 7),
('Inception', 148, 2010, 1, 2),
('Gladiador', 155, 2000, 1, 8),
('Interestelar', 169, 2014, 1, 2),
('El Señor de los Anillos: La Comunidad', 178, 2001, 1, 9),
('El Señor de los Anillos: Las Dos Torres', 179, 2002, 1, 9),
('El Señor de los Anillos: El Retorno del Rey', 201, 2003, 1, 9),
('Star Wars: Una Nueva Esperanza', 121, 1977, 1, 10),
('Star Wars: El Imperio Contraataca', 124, 1980, 1, 10),
('Star Wars: El Retorno del Jedi', 131, 1983, 1, 10),
('Toy Story', 81, 1995, 1, 11),
('Buscando a Nemo', 100, 2003, 1, 11),
('Shrek', 90, 2001, 1, 12),
('Los Increíbles', 115, 2004, 1, 11),
('Coco', 105, 2017, 1, 11),
('Up', 96, 2009, 1, 11),
('El Rey León', 88, 1994, 1, 11),
('Joker', 122, 2019, 1, 2),
('Parasite', 132, 2019, 1, 13),
('Mad Max: Fury Road', 120, 2015, 1, 14),
('La La Land', 128, 2016, 1, 2),
('Whiplash', 107, 2014, 1, 2);

Select * from tblPeliculas

insert into tblGeneros (NombreGenero)
VALUES
('Acción'),
('Drama'),
('Comedia'),
('Ciencia Ficción'),
('Aventura'),
('Animación'),
('Fantasía'),
('Suspenso'),
('Crimen'),
('Romance');

select * from tblGeneros

UPDATE tblPeliculas SET Id_Genero = 9  WHERE Titulo IN ('El Padrino','El Padrino II','Parasite');
UPDATE tblPeliculas SET Id_Genero = 1  WHERE Titulo IN ('El Caballero Oscuro','Gladiador','Mad Max: Fury Road');
UPDATE tblPeliculas SET Id_Genero = 10 WHERE Titulo IN ('Titanic','La La Land');
UPDATE tblPeliculas SET Id_Genero = 4  WHERE Titulo IN ('Avatar','Matrix','Interestelar');
UPDATE tblPeliculas SET Id_Genero = 5  WHERE Titulo IN ('Jurassic Park','El Señor de los Anillos: La Comunidad',
                                                      'El Señor de los Anillos: Las Dos Torres',
                                                      'El Señor de los Anillos: El Retorno del Rey',
                                                      'Star Wars: Una Nueva Esperanza',
                                                      'Star Wars: El Imperio Contraataca',
                                                      'Star Wars: El Retorno del Jedi')
UPDATE tblPeliculas SET Id_Genero = 2  WHERE Titulo IN ('Forrest Gump','Inception','Joker','Whiplash')
UPDATE tblPeliculas SET Id_Genero = 6  WHERE Titulo IN ('Toy Story','Buscando a Nemo','Los Increíbles',
                                                      'Coco','Up','El Rey León')
UPDATE tblPeliculas SET Id_Genero = 3  WHERE Titulo = 'Shrek'
UPDATE tblPeliculas SET Id_Genero = 1  WHERE Titulo = 'Avengers: Endgame';

insert into tblSalas (NombreSala, Capacidad)
values
('Sala 1', 120),
('Sala 2', 100),
('Sala 3', 150),
('Sala 4', 80),
('Sala 5', 200),
('Sala 6', 90),
('Sala 7', 110),
('Sala 8', 140),
('Sala 9', 160),
('Sala 10', 60);


insert into tblSillas (Id_Sala, Fila, Numero)
values
(1, 1, 1),
(1, 1, 2),
(1, 1, 3),
(1, 1, 4),
(1, 1, 5),
(1, 2, 1),
(1, 2, 2),
(1, 2, 3),
(1, 2, 4),
(1, 2, 5),
(1, 3, 1),
(1, 3, 2),
(1, 3, 3),
(1, 3, 4),
(1, 3, 5);

insert into tblSillas (Id_Sala, Fila, Numero)
values
(2, 1, 1),
(2, 1, 2),
(2, 1, 3),
(2, 1, 4),
(2, 1, 5),
(2, 2, 1),
(2, 2, 2),
(2, 2, 3),
(2, 2, 4),
(2, 2, 5),
(2, 3, 1),
(2, 3, 2),
(2, 3, 3),
(2, 3, 4),
(2, 3, 5);

insert into tblFuncion (FechaFuncion, HoraFuncion, Id_Sala, Id_Pelicula)
values
-- 28 de abril
('2026-04-28','18:00',1,1),
('2026-04-28','19:00',2,2),
('2026-04-28','20:00',3,3),

-- 29 de abril
('2026-04-29','18:00',4,4),
('2026-04-29','19:00',5,5),
('2026-04-29','20:00',6,6),

-- 30 de abril
('2026-04-30','18:00',7,7),
('2026-04-30','19:00',8,8),
('2026-04-30','20:00',9,9),

-- 1 de mayo
('2026-05-01','18:00',1,10),
('2026-05-01','19:00',2,11),
('2026-05-01','20:00',3,12),

-- 2 de mayo
('2026-05-02','18:00',4,13),
('2026-05-02','19:00',5,14),
('2026-05-02','20:00',6,15),

-- 3 de mayo
('2026-05-03','18:00',7,16),
('2026-05-03','19:00',8,17),
('2026-05-03','20:00',9,18),

-- 4 de mayo
('2026-05-04','18:00',1,19),
('2026-05-04','19:00',2,20),
('2026-05-04','20:00',3,21),

-- 5 de mayo
('2026-05-05','18:00',4,22),
('2026-05-05','19:00',5,23),
('2026-05-05','20:00',6,24),

-- 6 de mayo
('2026-05-06','18:00',7,25),
('2026-05-06','19:00',8,26),
('2026-05-06','20:00',9,27),

-- 7 de mayo
('2026-05-07','18:00',1,28),
('2026-05-07','19:00',2,29),
('2026-05-07','20:00',3,30);


select * from tblFuncion


insert into tblVentasFuncion (FechaVenta, Id_Funcion, Id_Sala, Id_Silla)
values
('2026-04-28 10:00', 1, 1, 1),
('2026-04-28 11:00', 2, 1, 2),
('2026-04-28 12:00', 3, 1, 3),

('2026-04-29 10:00', 4, 2, 4),
('2026-04-29 11:00', 5, 2, 5),
('2026-04-29 12:00', 6, 2, 6),

('2026-04-30 10:00', 7, 3, 7),
('2026-04-30 11:00', 8, 3, 8),
('2026-04-30 12:00', 9, 3, 9),

('2026-05-01 09:30', 10, 4, 10),
('2026-05-01 10:00', 11, 4, 11),
('2026-05-01 10:30', 12, 4, 12),

('2026-05-01 11:00', 13, 5, 13),
('2026-05-01 11:30', 14, 5, 14),
('2026-05-01 12:00', 15, 5, 15),

('2026-05-01 12:30', 16, 6, 16),
('2026-05-01 13:00', 17, 6, 17),
('2026-05-01 13:30', 18, 6, 18),
('2026-05-01 14:00', 19, 7, 19),
('2026-05-01 14:30', 20, 7, 20);

select * from tblVentasFuncion


insert into tblClientes (Nombre, Correo, Cedula)
values
('Juan Pérez', 'juan.perez@email.com', '111111001'),
('María Gómez', 'maria.gomez@email.com', '111111002'),
('Carlos Ruiz', 'carlos.ruiz@email.com', '111111003'),
('Ana Torres', 'ana.torres@email.com', '111111004'),
('Luis Martínez', 'luis.martinez@email.com', '111111005'),
('Paola Díaz', 'paola.diaz@email.com', '111111006'),
('Andrés Rojas', 'andres.rojas@email.com', '111111007'),
('Laura Mejía', 'laura.mejia@email.com', '111111008'),
('David López', 'david.lopez@email.com', '111111009'),
('Sofía Ramírez', 'sofia.ramirez@email.com', '111111010');

UPDATE tblVentasFuncion SET Id_Cliente = 1000 WHERE Id_Venta BETWEEN 1 AND 2;
UPDATE tblVentasFuncion SET Id_Cliente = 1001 WHERE Id_Venta BETWEEN 3 AND 4;
UPDATE tblVentasFuncion SET Id_Cliente = 1002 WHERE Id_Venta BETWEEN 5 AND 6;
UPDATE tblVentasFuncion SET Id_Cliente = 1003 WHERE Id_Venta BETWEEN 7 AND 8;
UPDATE tblVentasFuncion SET Id_Cliente = 1004 WHERE Id_Venta BETWEEN 9 AND 10;

UPDATE tblVentasFuncion SET Id_Cliente = 1001 WHERE Id_Venta BETWEEN 11 AND 13;
UPDATE tblVentasFuncion SET Id_Cliente = 1002 WHERE Id_Venta BETWEEN 14 AND 17;
UPDATE tblVentasFuncion SET Id_Cliente = 1003 WHERE Id_Venta BETWEEN 18 AND 20;


--Consultas:

-- a cuantas funciones ha ido un cliente
SELECT
    tblClientes.Id_Cliente,
    tblClientes.Nombre,
    COUNT(DISTINCT tblVentasFuncion.Id_Funcion) AS CantidadFunciones
FROM tblClientes
inner join tblVentasFuncion
    ON tblClientes.Id_Cliente = tblVentasFuncion.Id_Cliente
GROUP BY
    tblClientes.Id_Cliente,
    tblClientes.Nombre
ORDER BY
    CantidadFunciones DESC;

-- total vendido
SELECT
    SUM(tblVentasFuncion.PrecioVendido) AS TotalVendido
FROM tblVentasFuncion;

--película por genero
select * from tblGeneros 
select tblPeliculas.Titulo from tblPeliculas
where tblGeneros.NombreGenero = 'Accion'


SELECT
    tblGeneros.NombreGenero,
    tblPeliculas.Titulo
FROM tblPeliculas
inner JOIN tblGeneros
    ON tblPeliculas.Id_Genero = tblGeneros.Id_Genero
ORDER BY
tblPeliculas.Titulo,
    tblGeneros.NombreGenero;

--obtener el título de la película y el total vendido por cada película,
--ordenado de mayor a menor total vendido?

select * from tblFuncion

select tblPeliculas.Id_Pelicula = tblFuncion.Id_Pelicula
from tblPeliculas
inner join tblFuncion
on tblPeliculas.Id_Pelicula=tblFuncion.Id_Funcion
order by tblFuncion.PrecioFuncion


SELECT
    tblPeliculas.Titulo,
    SUM(tblVentasFuncion.PrecioVendido) AS TotalVendido
FROM tblPeliculas
INNER JOIN tblFuncion
    ON tblPeliculas.Id_Pelicula = tblFuncion.Id_Pelicula
INNER JOIN tblVentasFuncion
    ON tblFuncion.Id_Funcion = tblVentasFuncion.Id_Funcion
GROUP BY
    tblPeliculas.Titulo
ORDER BY
    TotalVendido DESC;

	--Escribe el SELECT para mostrar todas las películas con su título y año de estreno.
select * from tblPeliculas

select Titulo,AnioEstreno from tblPeliculas

--Muestra todas las películas estrenadas después del año 2010.

select Titulo, AnioEstreno from tblPeliculas where AnioEstreno > 2010

--Muestra los títulos de las películas ordenadas por año de estreno, de la más reciente a la más antigua.

select Titulo, AnioEstreno from tblPeliculas
order by AnioEstreno desc

--Muestra los títulos y años de estreno de las películas estrenadas entre 2000 y 2015, ordenadas por año ascendente.
select Titulo,AnioEstreno from tblPeliculas where AnioEstreno between 2000 and 2015 order by AnioEstreno asc

--Cómo harías un SELECT para saber cuántas películas hay en total en tblPeliculas?

select COUNT(1) from tblPeliculas

--Cómo harías un SELECT para saber cuántos géneros diferentes existen en la tabla tblGeneros?
--select count (NombreGenero) from tblGeneros
select count (distinct NombreGenero) from tblGeneros

--Muestra los títulos de las películas cuyo género sea “Acción”

select  *  from tblPeliculas
select  * from tblGeneros

--malo
select  tblPeliculas.Titulo,
tblGeneros.NombreGenero
from tblPeliculas
inner join tblGeneros
on tblPeliculas.Id_Pelicula = tblGeneros.Id_Genero
where tblGeneros.NombreGenero = 'Acción'


SELECT tblPeliculas.Titulo,
       tblGeneros.NombreGenero
FROM tblPeliculas
INNER JOIN tblGeneros
    ON tblPeliculas.Id_Genero = tblGeneros.Id_Genero
WHERE tblGeneros.NombreGenero = 'Acción';

--Cuántas películas hay por cada género?

--putooooooooooooooooooooooo Malo
select Titulo, NombreGenero from tblPeliculas
inner join tblGeneros
on tblPeliculas.Id_Genero = tblGeneros.Id_Genero
group by NombreGenero

SELECT tblGeneros.NombreGenero,
       COUNT(tblPeliculas.Id_Pelicula) AS CantidadPeliculas
FROM tblPeliculas
INNER JOIN tblGeneros
    ON tblPeliculas.Id_Genero = tblGeneros.Id_Genero
GROUP BY tblGeneros.NombreGenero;


--Muestra los nombres de los géneros que tienen más de 3 películas.
SELECT tblGeneros.NombreGenero,
       Count (tblPeliculas.Id_Pelicula) AS CantidadPeliculas
FROM tblPeliculas
INNER JOIN tblGeneros
    ON tblPeliculas.Id_Genero = tblGeneros.Id_Genero
	where Id_Pelicula>=3
GROUP BY tblGeneros.NombreGenero;


SELECT tblGeneros.NombreGenero,
       COUNT(tblPeliculas.Id_Pelicula) AS CantidadPeliculas
FROM tblPeliculas
INNER JOIN tblGeneros
    ON tblPeliculas.Id_Genero = tblGeneros.Id_Genero
GROUP BY tblGeneros.NombreGenero
HAVING COUNT(tblPeliculas.Id_Pelicula) > 3;

--Muestra el título de la película y el nombre del género al que pertenece.

select tblPeliculas.Titulo, tblGeneros.NombreGenero
from tblPeliculas
inner join tblGeneros
on tblPeliculas.Id_Genero = tblGeneros.Id_Genero

--Muestra el título de la película,
--la fecha de la función y la hora de la función
select * from tblPeliculas
select * from tblFuncion


select tblPeliculas.Titulo, tblFuncion.FechaFuncion, tblFuncion.HoraFuncion
from tblPeliculas


SELECT
    tblPeliculas.Titulo,
    tblFuncion.FechaFuncion,
    tblFuncion.HoraFuncion
FROM tblPeliculas
INNER JOIN tblFuncion
    ON tblPeliculas.Id_Pelicula = tblFuncion.Id_Pelicula;