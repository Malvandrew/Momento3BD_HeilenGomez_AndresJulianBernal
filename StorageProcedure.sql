----consultar Total ventas por rango de fecha
CREATE PROCEDURE sp_TotalVentasPorFecha
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    
    SELECT
        COUNT(*) AS CantidadVentas,
        SUM(PrecioVendido) AS TotalVendido
    FROM tblVentasFuncion
    WHERE FechaVenta BETWEEN @FechaInicio AND @FechaFin;
END;
------ejecutarlo
EXEC sp_TotalVentasPorFecha '2026-04-28', '2026-05-01';

--Historial de un cliente
CREATE PROCEDURE sp_HistorialCliente
    @Id_Cliente INT
AS
BEGIN
    
    SELECT
        C.Nombre,
        P.Titulo,
        F.FechaFuncion,
        F.HoraFuncion,
        V.PrecioVendido
    FROM tblClientes C
    INNER JOIN tblVentasFuncion V
        ON C.Id_Cliente = V.Id_Cliente
    INNER JOIN tblFuncion F
        ON V.Id_Funcion = F.Id_Funcion
    INNER JOIN tblPeliculas P
        ON F.Id_Pelicula = P.Id_Pelicula
    WHERE C.Id_Cliente = @Id_Cliente
    ORDER BY F.FechaFuncion DESC, F.HoraFuncion DESC;
END;
------ejecutarlo
EXEC sp_HistorialCliente 1001;



---Películas más vendidas top x
CREATE PROCEDURE sp_TopPeliculasVendidas
    @Top INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (@Top)
        P.Titulo,
        COUNT(V.Id_Venta) AS BoletosVendidos,
        SUM(V.PrecioVendido) AS TotalRecaudado
    FROM tblPeliculas P
    INNER JOIN tblFuncion F
        ON P.Id_Pelicula = F.Id_Pelicula
    INNER JOIN tblVentasFuncion V
        ON F.Id_Funcion = V.Id_Funcion
    GROUP BY P.Titulo
    ORDER BY TotalRecaudado DESC;
END;
------ejecutar:
EXEC sp_TopPeliculasVendidas 5;


--------Agregar películas
CREATE OR ALTER PROCEDURE dbo.sp_RegistrarPelicula
    @titulo VARCHAR(150),
    @duracion INT,
    @idGenero INT,
    @idProductor INT,
    @anioEstreno INT,
    @estado BIT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM dbo.tblPeliculas WHERE Titulo = @titulo)
    BEGIN
        PRINT 'Aviso: La película ya se encuentra registrada.';
    END
    ELSE
    BEGIN
        INSERT INTO dbo.tblPeliculas (Titulo, DuracionMins, Id_Genero, Id_Productor, AnioEstreno, Estado)
        VALUES (@titulo, @duracion, @idGenero, @idProductor, @anioEstreno, @estado);
        PRINT 'Película añadida al catálogo exitosamente.';
    END
END;
-------------ejecutarlo
EXEC dbo.sp_RegistrarPelicula 
    @titulo = 'Momemnto 3',
    @duracion = 140,
    @idGenero = 1,
    @idProductor = 2,
    @anioEstreno = 2005,
    @estado = 1;

--------------- Actualizar precio Función
CREATE OR ALTER PROCEDURE dbo.sp_ActualizarPrecioFuncion
    @idFuncion INT,
    @nuevoPrecio DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM dbo.tblFuncion WHERE Id_Funcion = @idFuncion)
    BEGIN
        UPDATE dbo.tblFuncion
        SET PrecioFuncion = @nuevoPrecio
        WHERE Id_Funcion = @idFuncion;
        PRINT 'Precio modificado con éxito.';
    END
    ELSE
    BEGIN
        PRINT 'Error: Código de función no válido.';
    END
END;
-------ejecutarlo

EXEC dbo.sp_ActualizarPrecioFuncion 
    @idFuncion = 2,
    @nuevoPrecio = 21000;

	select * from tblFuncion


SELECT name
FROM sys.procedures

