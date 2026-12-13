# Yellow Pages of the Las Rozas de Madrid City Council

Command-line finder for **contact details and reference persons** of the
Las Rozas de Madrid City Council: Mayor's Office (José de la Uz), Citizen Service 010,
Local Police and 112 emergencies, departments (Finance, Economy and Employment, Education
and Culture, Sports, Youth, Social Services, Health, Urban Planning, Environment,
Districts and Mobility, Fairs and Festivals), culture and libraries, sports centres,
health centres, seniors, education and tourism.
> ⚠️ **Always verify the data on the official website** ([lasrozas.es](https://www.lasrozas.es) /
> [electronic office](https://sede.lasrozas.es) / [Transparency portal](https://transparencia.lasrozas.es)) before any official use.
> Records include a `fuente` (source) column (official Las Rozas directory, checked 2026-12-11).
> It contains no private personal data: only public posts, service/switchboard phones and institutional websites.
> The official up-to-date list of councillors and political groups is on the Transparency Portal (record 78).

🌐 Languages: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Teaching guide: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Two versions, same data

| Platform | Technology | Folder | Executable in the release |
|---|---|---|---|
| **Linux** | Java 17+ (tested with OpenJDK 25) | `java/` | `PaginasAmarillasLasRozas.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoLasRozas/` | `PaginasAmarillasAytoLasRozas.exe` (win-x64) |

Both read the **same** `datos_contactos.csv` file (semicolon-separated, UTF-8), so you
fix a detail once and both programs see it.

## Quick use

**Linux (Java)**
```bash
./paginas-amarillas-las-rozas.sh                  # interactive menu
./paginas-amarillas-las-rozas.sh --listar
./paginas-amarillas-las-rozas.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-las-rozas.cmd                               :: interactive menu
buscar-las-rozas.cmd --buscar movilidad
PaginasAmarillasAytoLasRozas.exe --persona "José de la Uz"
```

**Accents are optional**: `lasrozas`, `policia`, `informacion` match Las Rozas de Madrid, Policía and
información just the same (normalised search).

## Options (identical in Java and .NET)

```
(no options)            Interactive menu
--listar | -l           List all contacts
--buscar <text> | -b    Search all fields
--categoria <text>      Filter by category/type (Deportes, Cultura, Servicio esencial…)
--persona <text>        Search by reference person or post
--telefono <text>       Search by telephone number (e.g. 91757)
--detalle <id>          Show one record by its number
--exportar <fmt> <path> Export the result: txt | csv | json | vcf (contact card)
--csv <path>            Use another data file
--probar | --test       Internal automatic test (PASS/FAIL)
--version | -v          Version
--ayuda | -h            Help
```

Exit codes: `0` ✅ found · `1` 🔍 no results · `2` ❌ usage error.
Handy in scripts: `program --buscar biblioteca || echo "not found"`.

## Build from source

```bash
bash scripts/compilar.sh     # creates dist/PaginasAmarillasLasRozas.jar and the win-x64 .exe
bash tests/probar.sh         # full test battery (Java + .NET)
```

## Structure

```
datos_contactos.csv                  Data (single source, hand-editable)
java/PaginasAmarillasLasRozas.java     Linux version (single file, no dependencies)
dotnet/PaginasAmarillasAytoLasRozas/   Windows version (.NET 10, C# console)
paginas-amarillas-las-rozas.sh          Linux launcher
buscar-las-rozas.cmd / .ps1             Windows launchers
scripts/compilar.sh                  Builds both versions
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab mirror
tests/probar.sh                      Automatic tests
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Automatic CI mirror
```

## GitHub ⇄ GitLab mirror (automatic, bidirectional)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas
- A push on either side is mirrored to the other with `git push --mirror` (GitHub
  Actions and GitLab CI). Mirroring refs **creates no new commits**, so no loops.
- Locally: `scripts/mirror_sync.sh` syncs in both directions (merges if diverged).
- Details, required secrets and verification: see `Guia_english.md` §9 and `docs/MIRROR_VERIFICACION.md`.

## Add or correct a contact

Edit `datos_contactos.csv` in a text editor (columns separated by `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Save as UTF-8 and that is it: both versions see it instantly. See guide §6.

## Licence

MIT — see `LICENSE`. A citizen help project; not an official product of the Las Rozas de Madrid
City Council. Institutional names and marks belong to their owners.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
