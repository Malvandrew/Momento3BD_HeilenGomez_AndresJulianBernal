create database dbCineMaxCesde;
use dbCineMaxCesde;

create table tblProductores (
Id_Productor smallint not null identity(1,1),
Nombre nvarchar(60) not null ,
Pais nvarchar(35)
);


alter table tblProductores
add constraint PK_tblProductores
primary key (Id_Productor);


create table tblPeliculas(
Id_Pelicula int primary key identity (1,1),
Titulo nvarchar(150) not null,
DuracionMins smallint not null,
AnioEstreno smallint not null,
Estado bit not null default 1
);


ALTER TABLE tblPeliculas
ADD Id_Productor SMALLINT NOT NULL;


alter table tblPeliculas
add constraint FK_tblPeliculas_tblProductores
foreign key (Id_Productor)
references tblProductores (Id_Productor);


create table tblGeneros(
Id_Genero tinyint primary key identity(1,1),
NombreGenero nvarchar(50)
);
alter table tblGeneros
alter column NombreGenero nvarchar(50) not null;

drop table tblGeneros;

create table tblGeneros(
Id_Genero tinyint primary key identity(1,1),
NombreGenero nvarchar(50) unique not null
);


alter table tblPeliculas
add Id_Genero tinyint null;

alter table tblPeliculas
alter column Id_Genero tinyint not null;


alter table tblPeliculas
add constraint FK_tblPeliculas_tblGeneros
foreign key (Id_Genero)
references tblGeneros (Id_Genero);

create table tblSalas(
Id_Sala smallint primary key identity (1,1),
NombreSala nvarchar(30) not null,
Capacidad tinyint not null
);

create table tblSilla (
Id_Silla smallint primary key identity (1,1),
Fila tinyint not null,
Numero tinyint not null
);


drop table tblSilla

create table tblSillas (
Id_Silla smallint primary key identity (1,1),
Fila tinyint not null,
Numero tinyint not null
);

alter table tblSillas
add Id_Sala smallint not null;

alter table tblSillas
add constraint FK_tblSalas_tblSillas
foreign key (Id_sala)
references tblSalas (Id_Sala)



create table tblFuncion (
    Id_Funcion INT NOT NULL IDENTITY(1,1),
    FechaFuncion DATE NOT NULL,
    HoraFuncion TIME NOT NULL,
    Id_Sala SMALLINT NOT NULL,
    Id_Pelicula INT NOT NULL
	);

	drop table tblFuncion

	create table tblFuncion (
    Id_Funcion INT primary key NOT NULL IDENTITY(1,1),
    FechaFuncion DATE NOT NULL,
    HoraFuncion TIME NOT NULL,
    Id_Sala SMALLINT NOT NULL,
    Id_Pelicula INT NOT NULL
	);

	select * from tblFuncion

alter table tblFuncion
	add constraint FK_tblFuncion_tblSalas
	foreign key (Id_Sala)
	references tblSalas (ID_Sala);
	


alter table tblFuncion
add constraint FK_tblFuncion_tblPeliculas
foreign key (Id_Pelicula)
references tblPeliculas (Id_Pelicula);


select * from tblFuncion

create Table tblVentasFuncion (
IdVenta int primary key identity(1,1),
FechaVenta datetime not null,
Id_Funcion int not null,
Id_Sala smallint not null,
ID_Silla smallint not null
)

alter table tblVentasFuncion
add constraint FK_tblVentasFuncion_tblFuncion
foreign key (Id_Funcion)
references tblFuncion (Id_Funcion);

alter table tblVentasFuncion
add constraint FK_tblVentasFuncion_tbl_Salas
foreign key (Id_sala)
references tblSalas(Id_Sala);

alter table tblVentasFuncion
add constraint FT_tblVentasFuncion_tblSillas
foreign key (Id_Silla)
references tblSillas (Id_silla),



create table tblClientes (
    Id_Cliente INT IDENTITY(1000,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(150) NOT NULL,
    Cedula NVARCHAR(20) NOT NULL unique
);

alter table tblVentasFuncion
add Id_Cliente int null



EXEC sp_rename 
    'tblVentasFuncion.IdVenta',
    'Id_Venta',
    'COLUMN';


UPDATE tblVentasFuncion SET Id_Cliente = 1000 WHERE Id_Venta BETWEEN 1 AND 2;
UPDATE tblVentasFuncion SET Id_Cliente = 1001 WHERE Id_Venta BETWEEN 3 AND 4;
UPDATE tblVentasFuncion SET Id_Cliente = 1002 WHERE Id_Venta BETWEEN 5 AND 6;
UPDATE tblVentasFuncion SET Id_Cliente = 1003 WHERE Id_Venta BETWEEN 7 AND 8;
UPDATE tblVentasFuncion SET Id_Cliente = 1004 WHERE Id_Venta BETWEEN 9 AND 10;

UPDATE tblVentasFuncion SET Id_Cliente = 1001 WHERE Id_Venta BETWEEN 11 AND 13;
UPDATE tblVentasFuncion SET Id_Cliente = 1002 WHERE Id_Venta BETWEEN 14 AND 17;
UPDATE tblVentasFuncion SET Id_Cliente = 1003 WHERE Id_Venta BETWEEN 18 AND 20;


alter table tblVentasFuncion
alter column Id_Cliente INT NOT NULL;

alter table tblVentasFuncion
add constraint FK_tblVentasFuncion_tblClientes
foreign key (Id_Cliente)
references tblClientes (Id_Cliente);


alter table tblFuncion
add PrecioFuncion decimal(10,2) NULL;


alter table tblFuncion
alter column PrecioFuncion decimal(10,2) NOT NULL;





alter table tblVentasFuncion
add PrecioVendido decimal(10,2) NULL;


alter table tblVentasFuncion
alter column PrecioVendido decimal(10,2) not null;

