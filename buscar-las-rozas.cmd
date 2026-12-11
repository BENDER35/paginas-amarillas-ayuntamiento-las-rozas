@echo off
rem Paginas Amarillas del Ayuntamiento de Las Rozas de Alarcon - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_LASROZAS_CSV=%DIR%datos_contactos.csv"
if exist "%DIR%PaginasAmarillasAytoLasRozas.exe" (
  "%DIR%PaginasAmarillasAytoLasRozas.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dist\PaginasAmarillasAytoLasRozas.exe" (
  "%DIR%dist\PaginasAmarillasAytoLasRozas.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoLasRozas\PaginasAmarillasAytoLasRozas.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoLasRozas\PaginasAmarillasAytoLasRozas.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
