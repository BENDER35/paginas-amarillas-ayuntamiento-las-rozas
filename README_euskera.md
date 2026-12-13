# Las Rozaseko Udalaren Orri Horiak

Kontsola-bilatzailea, **Las Rozas de Madrileko Udalaren kontaktu-datuak eta erreferentziazko pertsonak**
aurkitzeko: Alkabetza (José de la Uz), 010 Herritarrentzako Arreta, Toki Polizia eta 112 larrialdiak,
sailak (Ogasuna, Ekonomia eta Enplegua, Hezkuntza eta Kultura, Kirola, Gazteria, Gizarte Zerbitzuak,
Osasuna, Hirigintza, Ingurumena, Barrutiak eta Mugikortasuna, Azokak eta Jaiak), kultura eta liburutegiak,
kiroldegiak, osasun-zentroak, adinekoak, hezkuntza eta turismoa.
> ⚠️ **Egiaztatu datuak beti webgune ofizialean** ([lasrozas.es](https://www.lasrozas.es) /
> [egoitza elektronikoa](https://sede.lasrozas.es) / [Gardentasun ataria](https://transparencia.lasrozas.es)) erabilera ofiziala egin aurretik.
> Erregistroek `fuente` (iturria) zutabea dute (Las Rozaseko direktorio ofiziala, 2026-12-11an kontsultatua).
> Ez du daturik pertsonal pribaturik: kargu publikoak, zerbitzu/kontsulta telefonoak eta webgune instituzionalak soilik.
> Kontzejaleen eta talde politikoen zerrenda ofiziala Gardentasun Atarian dago (78. fitxa).

🌐 Hizkuntzak: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Gida didaktikoa: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Bi bertsio, datu berdinak

| Plataforma | Teknologia | Karpeta | Bertsioaren exekutagarria |
|---|---|---|---|
| **Linux** | Java 17+ (OpenJDK 25ekin probatua) | `java/` | `PaginasAmarillasLasRozas.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoLasRozas/` | `PaginasAmarillasAytoLasRozas.exe` (win-x64) |

Biek **fitxategi bera** irakurtzen dute: `datos_contactos.csv` (puntu eta koma, UTF-8).
Datu bat behin zuzentzen duzu, eta bi programek ikusten dute.

## Erabilera azkarra

**Linux (Java)**
```bash
./paginas-amarillas-las-rozas.sh                  # menu interaktiboa
./paginas-amarillas-las-rozas.sh --listar
./paginas-amarillas-las-rozas.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-las-rozas.cmd                               :: menu interaktiboa
buscar-las-rozas.cmd --buscar movilidad
PaginasAmarillasAytoLasRozas.exe --persona "José de la Uz"
```

**Azentuak aukerakoak dira**: `lasrozas`, `policia`, `informacion` hitzek Las Rozas de Madrid, Policía
eta información aurkitzen dituzte berdintsu (bilaketa normalizatua).

## Aukerak (berdinak Java-n eta .NET-en)

```
(aukerarik gabe)        Menu interaktiboa
--listar | -l           Harreman guztiak zerrendatu
--buscar <testua> | -b  Eremu guztietan bilatu
--categoria <testua>    Kategoria/motaren arabera iragazi (Deportes, Cultura…)
--persona <testua>      Erreferentziazko pertsona edo karguaren arabera bilatu
--telefono <testua>     Telefonoaren arabera bilatu (adib.: 91757)
--detalle <id>          Erregistro bat bere zenbakiz erakutsi
--exportar <fmt> <bidea> Emaitza esportatu: txt | csv | json | vcf (kontaktu-txartela)
--csv <bidea>           Beste datu-fitxategi bat erabili
--probar | --test       Barne-proba automatikoa (PASS/FAIL)
--version | -v          Bertsioa
--ayuda | -h            Laguntza
```

Irteera-kodeak: `0` ✅ aurkitua · `1` 🔍 emaitzarik gabe · `2` ❌ erabilera-errorea.
Scriptetan erabilgarria: `programa --buscar biblioteca || echo "ez dago"`.

## Iturritik konpilatu

```bash
bash scripts/compilar.sh     # dist/PaginasAmarillasLasRozas.jar eta win-x64 .exe sortzen ditu
bash tests/probar.sh         # proba-bateria osoa (Java + .NET)
```

## Egitura

```
datos_contactos.csv                  Datuak (iturri bakarra, eskuz editagarria)
java/PaginasAmarillasLasRozas.java     Linux bertsioa (fitxategi bakarra, mendekotasunik gabe)
dotnet/PaginasAmarillasAytoLasRozas/   Windows bertsioa (.NET 10, C# kontsola)
paginas-amarillas-las-rozas.sh          Linux abiarazlea
buscar-las-rozas.cmd / .ps1             Windows abiarazleak
scripts/compilar.sh                  Bi bertsioak konpilatzen ditu
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab ispilu
tests/probar.sh                      Proba automatikoak
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   CI ispilu automatikoa
```

## GitHub ⇄ GitLab ispilu (automatikoa, noranzko bikoa)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas
- Alde bateko push bakoitza bestera islatzen da `git push --mirror` erabiliz (GitHub
  Actions eta GitLab CI). Erreferentziak islatzeak **ez du commit berririk sortzen**,
  beraz ez dago begiztarik.
- Tokian tokiko: `scripts/mirror_sync.sh` bi noranzkoetan sinkronizatzen du (dibergente
  bada, fusionatzen du).
- Xehetasunak, beharrezko sekretuak eta egiaztapena: ikusi `Guia_euskera.md` §9 eta `docs/MIRROR_VERIFICACION.md`.

## Harreman bat gehitu edo zuzendu

Editatu `datos_contactos.csv` testu-editore batekin (zutabeak `;` bidez banatuta):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Gorde UTF-8an eta listo: bi bertsioek berehala ikusiko dute. Ikusi gida §6.

## Lizentzia

MIT — ikusi `LICENSE`. Herritarrei laguntzeko proiektua; ez da Las Rozaseko Udalaren
produktua. Izen instituzionala bere titularrena da.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
