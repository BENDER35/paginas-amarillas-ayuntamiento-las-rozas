# Windows — Páginas Amarillas del Ayuntamiento de Las Rozas de Madrid

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj`
- Lanzador/es en raíz: `buscar-las-rozas.cmd`, `buscar-las-rozas.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-las-rozas.ps1 --list
 windows\paginas-amarillas-ayuntamiento-las-rozas.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
