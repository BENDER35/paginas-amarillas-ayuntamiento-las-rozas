# Gida didaktikoa — Las Rozaseko Udalaren Orri Horiak

Hasteko pertsonentzat urratsez urratseko gida. Azkenean ariketak 🧪 eta arazoen
konponbide-taula 🔧 dituzu. Beste bertsioak: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Bable](Guia_bable.md).

---

## 1. Zer da programa hau?

Las Rozaseko Udalaren **telefono-agenda bat kontsolan** da. Dozenaka web-orri ireki beharrean,
hitz bat idazten duzu (`movilidad`, `deportes`, izen bat…) eta berehala erakusten dizu:
erakundea, erreferentziazko pertsona eta kargua, telefonoa, posta elektronikoa, helbidea,
weba, ordutegia eta oharrak.

- **Interneterik gabe** funtzionatzen du: datuak `datos_contactos.csv` fitxategian daude
  (78 kontaktu, 2026-12-11ean lasrozas.es-en kontsultatua).
- **Bi bertsio biki** daude: Java Linuxerako eta .NET (C#) Windowserako, komando
  berdinak erabiliz. Irakurri zure sistemaren atala.
- ⚠️ Datuak **publikoak eta orientagarriak** dira. Izapide ofizial baten aurretik,
  berretsi [lasrozas.es](https://lasrozas.es)-en edo [egoitza elektronikoan](https://sede.lasrozas.es).
  Ez sartu inoiz datu pribaturik CSVan.

Nor agintzen du Udalean: alkate-lehendakaria **José de la Uz** da (ongietorri instituzionala lasrozas.es/el-ayuntamiento helbidean, Plaza Mayor 1, 28231 Las Rozas de Madrid). Tokiko Gobernu Batzordea alkateak lehendakaritzen duen organo kolegiala da (7/1985 Legearen 23. artikulua); haren akten laburpenak Gardentasun Atarian argitaratzen dira. Kontzejari delegatuen zerrenda alkate-dekretuekin aldatzen denez, programa honek **ez ditu izenak asmatzen**: sail bakoitza bere telefono, helbide eta webgune ofizialekin agertzen da (16-36 fitxak), direktorio ofizialean argitaratutako erreferentziazko pertsonak sartuta daude («Dr. Ignacio Campo Martos» eta «Soledad Holgado Catalán», Lehen Mailako Arretako koordinatzaileak, 58-61 fitxak), eta Udal Korporazio osoa 78. fitxan / `transparencia.lasrozas.es/corporacion` helbidean kontsultatzen da. Bilatu pertsonak `--persona "José de la Uz"`, `--persona "Ignacio Campo"` edo `--persona "Soledad Holgado"` aginduekin.

## 2. Baldintzak

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Behar duzu | Java 17 edo berriagoa (`java -version`) | Windows 10/11. Releaseko `.exe` erabiltzen baduzu, **ezer gehiago ez**. Konpilatzeko, .NET SDK 10 |
| Konpilatzeko | `javac` (JDKarekin dator) | `dotnet` terminalean |

Ez dakizu Java duzun? Ireki terminal bat eta idatzi `java -version`. «Command not found»
ateratzen bada, instalatu `default-jdk` paketea (Ubuntu/Debian: `sudo apt install default-jdk`)
edo erabili releaseko `.jar` Java ≥17 edozeinekin.

## 3. Instalazioa

### A aukera — deskargatutako releasea (eginen errazena)
1. Deskargatu releasearen ZIPa (`PaginasAmarillasAytoLasRozas-v1.0.0.zip`).
2. Deskonprimitu nonahi (adib.: `~/Documentos/paginas-amarillas-ayuntamiento-las-rozas`).
3. **Garrantzitsua:** utzi `datos_contactos.csv` exekutagarrien ondoan (horrela dator).

### B aukera — kodetik (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
cd paginas-amarillas-ayuntamiento-las-rozas
bash scripts/compilar.sh        # dist/*.jar eta Windowseko .exe sortzen ditu
```

## 4. Erabilera Linuxen (Java)

```bash
./paginas-amarillas-las-rozas.sh                  # menu interaktiboa
./paginas-amarillas-las-rozas.sh --listar         # 44 fitxak ikusi
./paginas-amarillas-las-rozas.sh --buscar movilidad
./paginas-amarillas-las-rozas.sh --persona "José de la Uz"
./paginas-amarillas-las-rozas.sh --categoria Deportes
./paginas-amarillas-las-rozas.sh --telefono 91757
./paginas-amarillas-las-rozas.sh --detalle 15     # Udaltzaingoa
```
Abiarazlerik gabe: `javac -encoding UTF-8 -d java java/PaginasAmarillasLasRozas.java` eta gero
`java -cp java PaginasAmarillasLasRozas --buscar biblioteca`.
Jarrarekin: `java -jar dist/PaginasAmarillasLasRozas.jar --listar`.

## 5. Erabilera Windowsean (.NET)

```bat
buscar-las-rozas.cmd                              :: menu interaktiboa
buscar-las-rozas.cmd --buscar movilidad
buscar-las-rozas.ps1 --persona "Ignacio Campo"    :: PowerShell-etik
PaginasAmarillasAytoLasRozas.exe --listar        :: releaseko exekutagarria
```
Kodetik: ireki terminal bat `dotnet\PaginasAmarillasAytoLasRozas` karpetan eta exekutatu
`dotnet run -- --buscar deportes`.

## 6. Datuak ulertzea eta editatzea (datos_contactos.csv)

Lerro bakoitza fitxa bat da; zutabeak `;` (puntu eta koma) bidez banatzen dira:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Local de Las Rozas;Servicio esencial;Seguridad;Jefatura de Policía Local;Jefatura;91 637 00 00 / 91 757 93 00;—;Calle José Echegaray 10, 28231 Las Rozas;https://www.lasrozas.es/contacto/direcciones-y-telefonos/FichaPoliciaLocal;24 h (emergencias 112);Agente Tutor y seguridad vial;lasrozas.es - Directorio Seguridad
```
Harreman bat gehitzeko: kopiatu lerro bat, aldatu `id` berri batera (45, 46…), bete eremuak
eta gorde **UTF-8an** (Bloke-oharrean/Gedit-en aukeratu «UTF-8» gordetzean). Ez erabili `;` eremu
baten barruan; erabili komak. Berehala bilatu ahal izango duzu.

Trikimailua: bilaketak **maiuskulak eta azentuak baztertzen ditu**: `rozas` = `Las Rozas de Madrid` = `lasrozas`.

## 7. Emaitzak esportatzea

```bash
./paginas-amarillas-las-rozas.sh --buscar Las Rozas --exportar json resultados.json
./paginas-amarillas-las-rozas.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-las-rozas.cmd --exportar csv todos.csv
```
Formatuak: `txt` (fitxak), `csv` (kalkulu-orria), `json` (beste aplikazioetarako) eta `vcf`
(mugikorrean/helbide-liburuan inportatzen diren txartelak). Iragazki bat aurretik jartzen baduzu,
iragazki hori bakarrik esportatzen da.

## 8. Funtzionatzen duela probatzea

```bash
./paginas-amarillas-las-rozas.sh --probar     # barne-proba azkarra
bash tests/probar.sh                      # Java + .NET bateria osoa
```
`RESULTADO: TODO CORRECTO ✔` amaitu behar du. Windowsean `.exe`ak ere badu `--probar`
(gainera, Windowseko binarioa Wine-rekin exekutatuz egiaztatua).

## 9. GitHub ⇄ GitLab: ispilu automatiko bidirekzionala

Proiektua bi lekutan bizi da aldi berean eta **bere kabuz sinkronizatzen dira**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-las-rozas`) eta GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas`).

- **Automatikoa hodeian:** GitHubera egindako push batek `.github/workflows/mirror-a-gitlab.yml`
  abiarazten du (`GITLAB_MIRROR_TOKEN` sekretua erabiltzen du) eta GitLabera egindako push
  batek `.gitlab-ci.yml`-ko `mirror-a-github` lana abiarazten du (`GITHUB_TOKEN` aldagaia).
  Biek `git push --mirror` egiten dute: adarrak eta etiketak kopiatzen dituzte **commit berririk
  sortu gabe**, beraz ez da begizta infiniturik osatzen (beste aldeak commit hori jada du).
  Gainera, `.github/workflows/espejo-gitlab-a-github-programado.yml` 15 minuturo exekutatzen da
  eta GitLabek aurreratua duena GitHubera islatzen du (fast-forward soilik; dibergente badago
  ez du ezer ukitzen). Horrela ispiluak funtzionatzen jarraitzen du GitLab CIko runneren kuota
  agortuta dagoenean ere.
- **Zure ordenagailuan:** `bash scripts/mirror_push.sh` (bi aldeetara igo) eta
  `bash scripts/mirror_sync.sh` (bidirekzionala: alde bat aurrerago badago bestera bultzatzen du;
  biek commit berriak badituzte, fusionatu eta emaitza igotzen du).
- **Klona berri batean martxan jartzea:** gehitu bi urrunekoak eta sekretuak:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas.git
  ```
  GitHub → Ezarpenak → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (GitLab tokena, `api`/`write_repository` baimenarekin).
  GitLab → Ezarpenak → *CI/CD → Variables*: `GITHUB_TOKEN` (GitHub PAT `repo` escopearekin, maskaratua).
  Sekretu bat falta bada, ispiluak ohartarazpen batekin saltatzen du (CIak ez du huts egiten).
- **Egiaztatzea:** egin commit bat alde batean, begiratu bestearen ekintza/pipelinea eta alderatu
  SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Release honen egiaztapenaren
  erregistroa: `docs/MIRROR_VERIFICACION.md`.

## 10. Ariketak 🧪 (praktikatzeko)

1. Zerrendatu guztia eta zenbatu zenbat kirol instalazio dauden (`--categoria Deportes`).
2. Bilatu Mugikortasunaren erreferentziazko pertsona. Zein kargu du?
3. Bilatu `informacion` azenturik gabe. Funtzionatzen du? Zergatik?
4. Esportatu Kulturako fitxak VCFra eta inportatu zure mugikorra.
5. Gehitu praktika-harreman asmatu bat (id 99), bilatu eta gero ezabatu.
6. Egin proba-commit bat GitLaben soilik eta egiaztatu GitHubera bere kabuz iristen dela.
7. Exekutatu `--buscar zzzznoexiste`: 1 kodearekin irteten da. Erabili script bateko `if`ean.

## 11. Arazoen konponbidea 🔧

| Sintoma | Konponbidea |
|---|---|
| «java: command not found» | Instalatu JDK bat (`default-jdk`) edo erabili `.jar` dagoen Java ≥17 edozeinekin. |
| «ez da aurkitu datos_contactos.csv» | Utzi CSV exekutagarria/jarraren ondoan, edo pasa `--csv bidea`. Abiarazlea bere kabuz aurkitzen du. |
| Emaitzarik gabe | Probatu hitz laburrago bat azenturik gabe: `--buscar policia`. |
| `.exe`ak ez du irekitzen | Windows 10/11 behar duzu (win-x64). Konpilatzeko instalatu .NET SDK 10 eta erabili `buscar-las-rozas.cmd`. |
| Datu bat webgunean aldatu da | Editatu `datos_contactos.csv` (§6), gorde UTF-8an eta egin commit `scripts/mirror_push.sh` erabiliz. |

## 12. Pribatutasuna eta erabilera ona

lasrozas.es-eko gidaliberro ofizialean argitaratutako kargu publikoak eta zerbitzu/zentralita
telefonoak soilik daude. Akats bat antzematen baduzu (adibidez, zinegotzordetza baten aldaketa),
zuzen ezazu lerroa `fuente`-n URL ofiziala jarriz eta igo: ispiluak GitHubera eta GitLabera hedatuko du.
