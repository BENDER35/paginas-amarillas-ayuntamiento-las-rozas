# Páxines Amarilles del Conceyu d'Las Rozas de Madrid

Buscador de consola pa llocalizar **datos de contautu y persones de referencia** del
Conceyu de Las Rozas de Madrid: Alcaldía (José de la Uz), teléfonu 010 d'Atención al Ciudadanu,
Policía Local y emerxencies 112, conceyalíes (Facienda, Economía y Emplegu, Educación y Cultura,
Deportes, Mocedá, Servicios Sociales, Sanidá, Urbanismu, Mediu Ambiente, Distritos y Movilidá,
Feries y Fiestes), cultura y biblioteques, polideportivos, centros de salú, mayores, educación y turismu.
> ⚠️ **Verifica siempre los datos na web oficial** ([lasrozas.es](https://www.lasrozas.es) /
> [sede electrónica](https://sede.lasrozas.es) / [portal de Tresparencia](https://transparencia.lasrozas.es)) enantes d'un usu oficial.
> Los rexistros inclúin la columna `fuente` (direutoriu oficial de Las Rozas, consultáu'l 2026-12-11).
> Nun contién datos personales privaos: solo cargos públicos, teléfonos de serviciu/centralita y webs institucionales.
> La llista oficial y actualizada de conceyales y grupos políticos consúltase nel Portal de Tresparencia (ficha 78).

🌐 Idiomes: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, mesmos datos

| Plataforma | Teunoloxía | Carpeta | Executable na release |
|---|---|---|---|
| **Linux** | Java 17+ (probáu con OpenJDK 25) | `java/` | `PaginasAmarillasLasRozas.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoLasRozas/` | `PaginasAmarillasAytoLasRozas.exe` (win-x64) |

Dambes versiones lleen el **mesmu** ficheru `datos_contactos.csv` (puntu y coma, UTF-8),
asina que corrixes un datu una vegada y val pa dambos programes.

## Usu rápidu

**Linux (Java)**
```bash
./paginas-amarillas-las-rozas.sh                  # menú interactivu
./paginas-amarillas-las-rozas.sh --listar
./paginas-amarillas-las-rozas.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-las-rozas.cmd                               :: menú interactivu
buscar-las-rozas.cmd --buscar movilidad
PaginasAmarillasAytoLasRozas.exe --persona "José de la Uz"
```

**Ensin acentos tamién funciona**: `lasrozas`, `policia`, `informacion` atopen Las Rozas de Madrid,
Policía ya información igual (busca normalizada).

## Opciones (idéntiques en Java y .NET)

```
(ensin opciones)         Menú interactivu
--listar | -l           Llistar tolos contautos
--buscar <testu> | -b   Buscar en tolos campos
--categoria <testu>     Filtrar por categoría/tipu (Deportes, Cultura, Servicio esencial…)
--persona <testu>       Buscar por persona de referencia o cargu
--telefono <testu>      Buscar por telefónu (ex.: 91757)
--detalle <id>          Amosar un rexistru pol so númberu
--exportar <fmt> <ruta> Exportar el resultáu: txt | csv | json | vcf (tarxeta de contautos)
--csv <ruta>            Usar otru ficheru de datos
--probar | --test       Prueba automática interna (PASS/FAIL)
--version | -v          Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ atopáu · `1` 🔍 ensin resultaos · `2` ❌ error d'usu.
Ideal pa scripts: `programa --buscar biblioteca || echo "nun ta"`.

## Compilar dende'l códigu fonte

```bash
bash scripts/compilar.sh     # xenera dist/PaginasAmarillasLasRozas.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebes (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fonte única, editable a mano)
java/PaginasAmarillasLasRozas.java     Versión Linux (un solu ficheru, ensin dependencies)
dotnet/PaginasAmarillasAytoLasRozas/   Versión Windows (.NET 10, consola C#)
paginas-amarillas-las-rozas.sh          Llanzador Linux
buscar-las-rozas.cmd / .ps1             Llanzadores Windows
scripts/compilar.sh                  Compilación de dambes versiones
scripts/mirror_push.sh / mirror_sync.sh  Espeyu GitHub ⇄ GitLab
tests/probar.sh                      Pruebes automátiques
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espeyu automáticu en CI
```

## Espeyu GitHub ⇄ GitLab (bidireccional automáticu)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas
- Cada push nun llau refléxase nel otru con `git push --mirror` (GitHub Actions
  y GitLab CI). Como espeyar referencies **nun crea commits nuevos**, nun hai bucles.
- En local: `scripts/mirror_sync.sh` sincroniza en dambes direuciones (fusiona si diverxen).
- Detalle, secretu necesarios y verificación: ver `Guia_bable.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Amestar o corrixir un contautu

Edita `datos_contactos.csv` con un editor de testu (columnes dixebraes por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guarda en UTF-8 y llistu: dambes versiones véenlu al intre. Ver la guía §6.

## Llicencia

MIT — ver `LICENSE`. Proyeutu ciudadanu d'ayuda; nun ye un productu oficial del
Conceyu d'Las Rozas de Madrid. Marques y nomes institucionales pertenecen a los sos titulares.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
