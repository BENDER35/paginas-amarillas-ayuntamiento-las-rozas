# Páginas Amarillas del Ayuntamiento de Las Rozas de Madrid

Buscador de consola para localizar **datos de contacto y personas de referencia** del
Ayuntamiento de Las Rozas de Madrid: Alcaldía (José de la Uz), teléfono 010 de Atención
al Ciudadano, Policía Local y emergencias 112, concejalías (Hacienda, Economía y Empleo,
Educación y Cultura, Deportes, Juventud, Servicios Sociales, Sanidad, Urbanismo, Medio
Ambiente, Distritos y Movilidad, Ferias y Fiestas), cultura y bibliotecas, polideportivos,
centros de salud, mayores, educación y turismo.
> ⚠️ **Verifica siempre los datos en la web oficial** ([lasrozas.es](https://www.lasrozas.es) /
> [sede electrónica](https://sede.lasrozas.es) / [portal de Transparencia](https://transparencia.lasrozas.es)) antes de un uso oficial.
> Los registros incluyen la columna `fuente` (directorio oficial de Las Rozas, consultado el 2026-12-11).
> No contiene datos personales privados: solo cargos públicos, teléfonos de servicio/centralita y webs institucionales.
> La lista oficial y actualizada de concejales y grupos políticos se consulta en el Portal de Transparencia (ficha 78).

🌐 Idiomas: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, mismos datos

| Plataforma | Tecnología | Carpeta | Ejecutable en la release |
|---|---|---|---|
| **Linux** | Java 17+ (probado con OpenJDK 25) | `java/` | `PaginasAmarillasLasRozas.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoLasRozas/` | `PaginasAmarillasAytoLasRozas.exe` (win-x64) |

Ambas leen el **mismo** fichero `datos_contactos.csv` (punto y coma, UTF-8), así que
corriges un dato una sola vez y vale para los dos programas.

## Uso rápido

**Linux (Java)**
```bash
./paginas-amarillas-las-rozas.sh                  # menú interactivo
./paginas-amarillas-las-rozas.sh --listar
./paginas-amarillas-las-rozas.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-las-rozas.cmd                               :: menú interactivo
buscar-las-rozas.cmd --buscar movilidad
PaginasAmarillasAytoLasRozas.exe --persona "José de la Uz"
```

**Sin acentos también funciona**: `lasrozas`, `policia`, `informacion` encuentran
Las Rozas de Madrid, Policía e información igual (búsqueda normalizada).

## Opciones (idénticas en Java y .NET)

```
(sin opciones)          Menú interactivo
--listar | -l           Listar todos los contactos
--buscar <texto> | -b   Buscar en todos los campos
--categoria <texto>     Filtrar por categoría/tipo (Deportes, Cultura, Servicio esencial…)
--persona <texto>       Buscar por persona de referencia o cargo
--telefono <texto>      Buscar por teléfono (ej.: 91757)
--detalle <id>          Mostrar un registro por su número
--exportar <fmt> <ruta> Exportar el resultado: txt | csv | json | vcf (tarjeta de contactos)
--csv <ruta>            Usar otro fichero de datos
--probar | --test       Prueba automática interna (PASS/FAIL)
--version | -v          Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ encontrado · `1` 🔍 sin resultados · `2` ❌ error de uso.
Ideal para scripts: `programa --buscar biblioteca || echo "no está"`.

## Compilar desde el código fuente

```bash
bash scripts/compilar.sh     # genera dist/PaginasAmarillasLasRozas.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebas (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fuente única, editable a mano)
java/PaginasAmarillasLasRozas.java     Versión Linux (un solo fichero, sin dependencias)
dotnet/PaginasAmarillasAytoLasRozas/   Versión Windows (.NET 10, consola C#)
paginas-amarillas-las-rozas.sh          Lanzador Linux
buscar-las-rozas.cmd / .ps1             Lanzadores Windows
scripts/compilar.sh                  Compilación de ambas versiones
scripts/mirror_push.sh / mirror_sync.sh  Espejo GitHub ⇄ GitLab
tests/probar.sh                      Pruebas automáticas
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espejo automático en CI
```

## Espejo GitHub ⇄ GitLab (bidireccional automático)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas
- Cada push en un lado se refleja en el otro con `git push --mirror` (GitHub Actions
  y GitLab CI). Como un espejo de referencias **no crea commits nuevos**, no hay bucles.
- En local: `scripts/mirror_sync.sh` sincroniza en ambos sentidos (fusiona si divergen).
- Detalle, secretos necesarios y verificación: ver `Guia_espanol.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Añadir o corregir un contacto

Edita `datos_contactos.csv` con un editor de texto (columnas separadas por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guarda en UTF-8 y listo: las dos versiones lo verán al instante. Ver la guía §6.

## Licencia

MIT — ver `LICENSE`. Proyecto ciudadano de ayuda; no es un producto oficial del
Ayuntamiento de Las Rozas de Madrid. Marcas y nombres institucionales pertenecen a sus titulares.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`paginas-amarillas-las-rozas.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-las-rozas.cmd` / `windows/paginas-amarillas-ayuntamiento-las-rozas.ps1`, o el proyecto .NET: `dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-las-rozas.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-las-rozas.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-las-rozas.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-las-rozas.sh` | `bash termux/paginas-amarillas-ayuntamiento-las-rozas.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-las-rozas.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-las-rozas.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
