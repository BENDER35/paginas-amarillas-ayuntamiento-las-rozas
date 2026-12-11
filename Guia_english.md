# Teaching guide — Yellow Pages of the Las Rozas de Madrid City Council

A step-by-step guide for beginners. At the end you will find exercises 🧪 and a
troubleshooting table 🔧. Other versions: [Español](Guia_espanol.md) ·
[Euskera](Guia_euskera.md) · [Bable](Guia_bable.md).

---

## 1. What is this program?

It is a **command-line telephone directory** for the Las Rozas de Madrid City Council. Instead of
opening dozens of web pages, you type a word (`movilidad`, `deportes`, a name…) and it
instantly shows: organisation, reference person and post, telephone, e-mail, address,
website, opening hours and notes.

- It works **offline**: the data lives in `datos_contactos.csv`
  (78 contacts, checked on lasrozas.es on 2026-12-11).
- There are **two twin versions**: Java for Linux and .NET (C#) for Windows, with the
  same commands. Read your system's section.
- ⚠️ The data are **public and indicative**. Before any official procedure, confirm them
  at [lasrozas.es](https://lasrozas.es) or the [electronic office](https://sede.lasrozas.es).
  Never put private data in the CSV.

Who runs the Council: the Mayor-President is **José de la Uz** (official welcome at lasrozas.es/el-ayuntamiento, Plaza Mayor 1, 28231 Las Rozas de Madrid). The Local Governing Board is the collegiate body chaired by the Mayor (art. 23 of Law 7/1985); its minutes are published on the Transparency Portal. As delegated councillor lists change by mayoral decree, this program **does not invent names**: each department appears with its official phone, address and website (records 16-36), published reference persons are included (“Dr. Ignacio Campo Martos” and “Soledad Holgado Catalán”, Primary Care coordinators, records 58-61), and the full Municipal Corporation is at record 78 / `transparencia.lasrozas.es/corporacion`. Find people with `--persona "José de la Uz"`, `--persona "Ignacio Campo"` or `--persona "Soledad Holgado"`.

## 2. Requirements

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| You need | Java 17 or later (`java -version`) | Windows 10/11. With the release `.exe`, **nothing else**. To build, .NET SDK 10 |
| To build | `javac` (bundled with the JDK) | `dotnet` in the terminal |

Not sure you have Java? Open a terminal and type `java -version`. If it says
“command not found”, install the `default-jdk` package (Ubuntu/Debian:
`sudo apt install default-jdk`) or run the release `.jar` with any Java ≥17.

## 3. Installation

### Option A — downloaded release (easiest)
1. Download the release ZIP (`PaginasAmarillasAytoLasRozas-v1.0.0.zip`).
2. Unzip it anywhere (e.g. `~/Documentos/paginas-amarillas-ayuntamiento-las-rozas`).
3. **Important:** keep `datos_contactos.csv` next to the executables (it already is).

### Option B — from source (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
cd paginas-amarillas-ayuntamiento-las-rozas
bash scripts/compilar.sh        # creates dist/*.jar and the Windows .exe
```

## 4. Use on Linux (Java)

```bash
./paginas-amarillas-las-rozas.sh                  # interactive menu
./paginas-amarillas-las-rozas.sh --listar         # show all 44 cards
./paginas-amarillas-las-rozas.sh --buscar movilidad
./paginas-amarillas-las-rozas.sh --persona "José de la Uz"
./paginas-amarillas-las-rozas.sh --categoria Deportes
./paginas-amarillas-las-rozas.sh --telefono 91757
./paginas-amarillas-las-rozas.sh --detalle 15     # Local Police
```
Without the launcher: `javac -encoding UTF-8 -d java java/PaginasAmarillasLasRozas.java`, then
`java -cp java PaginasAmarillasLasRozas --buscar biblioteca`.
With the jar: `java -jar dist/PaginasAmarillasLasRozas.jar --listar`.

## 5. Use on Windows (.NET)

```bat
buscar-las-rozas.cmd                              :: interactive menu
buscar-las-rozas.cmd --buscar movilidad
buscar-las-rozas.ps1 --persona "Ignacio Campo"    :: from PowerShell
PaginasAmarillasAytoLasRozas.exe --listar        :: release executable
```
From source: open a terminal in `dotnet\PaginasAmarillasAytoLasRozas` and run
`dotnet run -- --buscar deportes`.

## 6. Understanding and editing the data (datos_contactos.csv)

Each line is a card; columns are separated by `;` (semicolon):
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Local de Las Rozas;Servicio esencial;Seguridad;Jefatura de Policía Local;Jefatura;91 637 00 00 / 91 757 93 00;—;Calle José Echegaray 10, 28231 Las Rozas;https://www.lasrozas.es/contacto/direcciones-y-telefonos/FichaPoliciaLocal;24 h (emergencias 112);Agente Tutor y seguridad vial;lasrozas.es - Directorio Seguridad
```
To add a contact: copy a line, give it a new `id` (45, 46…), fill in the fields and
save **as UTF-8** (in Notepad/Gedit choose “UTF-8” when saving). Do not use `;` inside
a field; use commas. You can search for it right away.

Trick: search **ignores case and accents**: `rozas` = `Las Rozas de Madrid` = `lasrozas`.

## 7. Exporting results

```bash
./paginas-amarillas-las-rozas.sh --buscar Las Rozas --exportar json resultados.json
./paginas-amarillas-las-rozas.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-las-rozas.cmd --exportar csv todos.csv
```
Formats: `txt` (cards), `csv` (spreadsheet), `json` (for other apps) and `vcf`
(contact cards you import into your phone/address book). Put a filter first and only
that filter is exported.

## 8. Testing that it works

```bash
./paginas-amarillas-las-rozas.sh --probar     # quick internal test
bash tests/probar.sh                      # full Java + .NET battery
```
It must end with `RESULTADO: TODO CORRECTO ✔`. On Windows the `.exe` also has
`--probar` (additionally verified by running the Windows binary under Wine).

## 9. GitHub ⇄ GitLab: automatic bidirectional mirror

The project lives in two places at once and **they sync themselves**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-las-rozas`) and GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas`).

- **Automatic in the cloud:** a push to GitHub triggers `.github/workflows/mirror-a-gitlab.yml`
  (uses the `GITLAB_MIRROR_TOKEN` secret) and a push to GitLab triggers the
  `mirror-a-github` job in `.gitlab-ci.yml` (uses the `GITHUB_TOKEN` variable).
  Both run `git push --mirror`: they copy branches and tags **without creating
  commits**, so no infinite loops form (the other side already has that commit).
  In addition, `.github/workflows/espejo-gitlab-a-github-programado.yml` runs every
  15 minutes and reflects into GitHub whatever GitLab has ahead (fast-forward only;
  if diverged it touches nothing). This keeps the mirror working even if the GitLab
  CI runner quota is exhausted.
- **On your computer:** `bash scripts/mirror_push.sh` (push to both) and
  `bash scripts/mirror_sync.sh` (bidirectional: whichever side is ahead is pushed to
  the other; if both have new commits it merges and pushes the result).
- **Setting it up on a new clone:** add both remotes and the secrets:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas.git
  ```
  GitHub → Settings → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (GitLab token with `api`/`write_repository` permission).
  GitLab → Settings → *CI/CD → Variables*: `GITHUB_TOKEN` (GitHub PAT with `repo` scope, masked).
  If a secret is missing, the mirror is skipped with a warning (CI does not fail).
- **Verifying:** make a commit on one side, watch the other side's action/pipeline and
  compare the SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Record of
  this release's verification: `docs/MIRROR_VERIFICACION.md`.

## 10. Exercises 🧪 (to practise)

1. List everything and count the sports facilities (`--categoria Deportes`).
2. Find Mobility's reference person. What is their post?
3. Search `informacion` without an accent. Does it work? Why?
4. Export the Culture cards to VCF and import them into your phone.
5. Add a made-up practice contact (id 99), search for it, then delete it.
6. Make a test commit only on GitLab and check it arrives at GitHub by itself.
7. Run `--buscar zzzznoexiste`: it exits with code 1. Use it in a script `if`.

## 11. Troubleshooting 🔧

| Symptom | Solution |
|---|---|
| “java: command not found” | Install a JDK (`default-jdk`) or run the `.jar` with any Java ≥17 present. |
| “datos_contactos.csv not found” | Keep the CSV next to the executable/jar, or pass `--csv path`. The launcher finds it for you. |
| No results | Try a shorter word without accents: `--buscar policia`. |
| The `.exe` won't open | You need Windows 10/11 (win-x64). To build, install the .NET SDK 10 and use `buscar-las-rozas.cmd`. |
| A detail changed on the web | Edit `datos_contactos.csv` (§6), save as UTF-8 and commit with `scripts/mirror_push.sh`. |

## 12. Privacy and good use

Only public posts and service/switchboard telephones published in the official
lasrozas.es directory are included. If you spot an error (e.g. a department change),
fix the row with the official URL in `fuente` and push it: the mirror will propagate
it to GitHub and GitLab.
