# Páginas Amarillas del Ayuntamiento de Las Rozas de Madrid — lanzador Windows (.NET / PowerShell)
# Uso: .\buscar-las-rozas.ps1 --buscar movilidad
$Dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$env:PAGINAS_LASROZAS_CSV = Join-Path $Dir "datos_contactos.csv"
$Exe = Join-Path $Dir "PaginasAmarillasAytoLasRozas.exe"
if (-not (Test-Path $Exe)) { $Exe = Join-Path $Dir "dist\PaginasAmarillasAytoLasRozas.exe" }
$Proj = Join-Path $Dir "dotnet\PaginasAmarillasAytoLasRozas\PaginasAmarillasAytoLasRozas.csproj"
if (Test-Path $Exe) { & $Exe @args; exit $LASTEXITCODE }
if (Test-Path $Proj) { dotnet run --project $Proj -- @args; exit $LASTEXITCODE }
Write-Error "No se encontro el ejecutable ni el proyecto .NET. Revisa Guia_espanol.md"
exit 2
