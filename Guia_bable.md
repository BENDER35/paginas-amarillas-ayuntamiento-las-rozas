# Guía didáctica — Páxines Amarilles del Conceyu d'Las Rozas de Madrid

Guía pasu a pasu, pa persones que empiecen. Al final tienes exercicios 🧪 y un
solucionador de problemes 🔧. Otres versiones: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Euskera](Guia_euskera.md).

---

## 1. ¿Qué ye esti programa?

Ye una **axenda telefónica de consola** del Conceyu d'Las Rozas de Madrid. En vez d'abrir
decenes de páxines web, escribes una pallabra (`movilidad`, `deportes`, un nome…)
y amósate al instante: organismu, persona de referencia y cargu, telefónu,
e-mail, direición, web, horariu y notes.

- Funciona **ensin internet**: los datos tán nel ficheru `datos_contactos.csv`
  (78 contautos, consultaos en lasrozas.es el 2026-12-11).
- Hai **dos versiones ximielgues**: Java pa Linux y .NET (C#) pa Windows, coles
  mesmes órdenes. Lee la seición del to sistema.
- ⚠️ Son datos **públicos y orientativos**. Enantes d'un trámite oficial, confírmalos en
  [lasrozas.es](https://lasrozas.es) o na [sede electrónica](https://sede.lasrozas.es).
  Nunca metas datos privaos nel CSV.

Quién manda nel Conceyu: l'alcalde-presidente ye **José de la Uz** (bienvenida institucional en lasrozas.es/el-ayuntamiento, Plaza Mayor 1, 28231 Las Rozas de Madrid). La Xunta de Gobiernu Local ye l'órganu colexáu que preside l'alcalde (art. 23 de la Llei 7/1985); los sos estractos d'actes publíquense nel Portal de Tresparencia. Como la llista de conceyales delegaos camuda colos decretos d'alcaldía, esti programa **nun inventa nomes**: cada conceyalía apaez col so teléfonu, direición y web oficiales (fiches 16-36), les persones de referencia publicaes nel direutoriu oficial sí tán («Dr. Ignacio Campo Martos» y «Soledad Holgado Catalán», coordinadores d'Atención Primaria, fiches 58-61), y la Corporación Municipal completa consúltase na ficha 78 / `transparencia.lasrozas.es/corporacion`. Llocaliza persones con `--persona "José de la Uz"`, `--persona "Ignacio Campo"` o `--persona "Soledad Holgado"`.

## 2. Requisitos

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Precises | Java 17 o posterior (`java -version`) | Windows 10/11. Si uses el `.exe` de la release, **nada más**. Si compiles, .NET SDK 10 |
| Pa compilar | `javac` (incluyíu nel JDK) | `dotnet` na terminal |

¿Nun sabes si tienes Java? Abri una terminal y escribe `java -version`. Si sale
«command not found», instala'l paquete `default-jdk` (Ubuntu/Debian:
`sudo apt install default-jdk`) o usa'l `.jar` de la release con cualquier Java ≥17.

## 3. Instalación

### Opción A — release descargada (lo más fácil)
1. Descarga'l ZIP de la release (`PaginasAmarillasAytoLasRozas-v1.0.0.zip`).
2. Descomprímilu onde quieras (p. ex. `~/Documentos/paginas-amarillas-ayuntamiento-las-rozas`).
3. **Importante:** dexa `datos_contactos.csv` xuntu a los executables (ya vien asina).

### Opción B — dende'l códigu (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
cd paginas-amarillas-ayuntamiento-las-rozas
bash scripts/compilar.sh        # crea dist/*.jar y el .exe de Windows
```

## 4. Usu en Linux (Java)

```bash
./paginas-amarillas-las-rozas.sh                  # menú interactivu
./paginas-amarillas-las-rozas.sh --listar         # ver les 44 fices
./paginas-amarillas-las-rozas.sh --buscar movilidad
./paginas-amarillas-las-rozas.sh --persona "José de la Uz"
./paginas-amarillas-las-rozas.sh --categoria Deportes
./paginas-amarillas-las-rozas.sh --telefono 91757
./paginas-amarillas-las-rozas.sh --detalle 15     # Policía Llocal
```
Ensin llanzador: `javac -encoding UTF-8 -d java java/PaginasAmarillasLasRozas.java` y llueu
`java -cp java PaginasAmarillasLasRozas --buscar biblioteca`.
Col jar: `java -jar dist/PaginasAmarillasLasRozas.jar --listar`.

## 5. Usu en Windows (.NET)

```bat
buscar-las-rozas.cmd                              :: menú interactivu
buscar-las-rozas.cmd --buscar movilidad
buscar-las-rozas.ps1 --persona "Ignacio Campo"    :: dende PowerShell
PaginasAmarillasAytoLasRozas.exe --listar        :: executable de la release
```
Dende'l códigu: abri una terminal en `dotnet\PaginasAmarillasAytoLasRozas` y executa
`dotnet run -- --buscar deportes`.

## 6. Entender y editar los datos (datos_contactos.csv)

Cada llinia ye una ficha; les columnes van dixebraes por `;` (puntu y coma), asina:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Local de Las Rozas;Servicio esencial;Seguridad;Jefatura de Policía Local;Jefatura;91 637 00 00 / 91 757 93 00;—;Calle José Echegaray 10, 28231 Las Rozas;https://www.lasrozas.es/contacto/direcciones-y-telefonos/FichaPoliciaLocal;24 h (emergencias 112);Agente Tutor y seguridad vial;lasrozas.es - Directorio Seguridad
```
Pa amestrar un contautu: copia una llinia, camuda'l `id` por unu nuevu (45, 46…),
rellena los campos y guarda **en UTF-8** (nel Bloc de notes/Gedit elixi «UTF-8» al
guardar). Nun uses `;` dientro d'un campu; usa comes. Al intre podrás buscalu.

Trucu: la busca **ignora mayúscules y acentos**: `rozas` = `Las Rozas de Madrid` = `lasrozas`.

## 7. Exportar resultaos

```bash
./paginas-amarillas-las-rozas.sh --buscar Las Rozas --exportar json resultados.json
./paginas-amarillas-las-rozas.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-las-rozas.cmd --exportar csv todos.csv
```
Formatos: `txt` (fiches), `csv` (fueya de cálculu), `json` (pa otres apps) y
`vcf` (tarxetes qu'importes nel móvil/llibreta de direiciones). Si pones
primero un filtru, esporta solu esi filtru.

## 8. Probar que funciona

```bash
./paginas-amarillas-las-rozas.sh --probar     # prueba interna rápida
bash tests/probar.sh                      # batería completa Java + .NET
```
Debe terminar en `RESULTADO: TODO CORRECTO ✔`. En Windows, el `.exe` tamién trae
`--probar` (verificáu amás executando el binariu de Windows con Wine).

## 9. GitHub ⇄ GitLab: espeyu bidireccional automáticu

El proyeutu vive en dos sitios a la vegada y **sincronícense solos**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-las-rozas`) y GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas`).

- **Automáticu na nube:** un push a GitHub dispara `.github/workflows/mirror-a-gitlab.yml`
  (usa'l secretu `GITLAB_MIRROR_TOKEN`) y un push a GitLab dispara'l trabayu
  `mirror-a-github` de `.gitlab-ci.yml` (usa la variable `GITHUB_TOKEN`).
  Dambos facen `git push --mirror`: copien rames y etiquetes **ensin crear commits**, por eso
  nun se formen bucles infinitos (l'otru llau yá tien esi mesmu commit).
  Amás, `.github/workflows/espejo-gitlab-a-github-programado.yml` execútase cada
  15 minutos y reflésxase en GitHub lo que GitLab tenga de más (solo fast-forward;
  si hubiera diverxencia nun toca nada). Asina l'espeyu funciona mesmo si la
  cuota de runners de GitLab CI ta escosada.
- **Nel to ordenador:** `bash scripts/mirror_push.sh` (xubir a dambos) y
  `bash scripts/mirror_sync.sh` (bidireccional: si un llau va per delantre empuja al
  otru; si los dos tienen commits nuevos, fúndelos y xube'l resultáu).
- **Ponerlo en marcha nun clon nuevu:** amestá los dos remotos y los secretos:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-las-rozas.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-las-rozas.git
  ```
  GitHub → Axustes → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (token de GitLab con permisu `api`/`write_repository`).
  GitLab → Axustes → *CI/CD → Variables*: `GITHUB_TOKEN` (PAT de GitHub con scope `repo`, enmascarada).
  Si falta un secretu, l'espeyu omítese con un avisu (la CI nun falla).
- **Verificar:** fai un commit nun llau, mira l'aición/pipeline del otru y compara
  el SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Rexistru de la
  verificación d'esta release: `docs/MIRROR_VERIFICACION.md`.

## 10. Exercicios 🧪 (pa practicar)

1. Llista todo y cunta cuántes instalaciones deportives hai (`--categoria Deportes`).
2. Busca la persona de referencia de Movilidá. ¿Qué cargu tien?
3. Busca `informacion` ensin acentu. ¿Funciona? ¿Por qué?
4. Esporta les fiches de Cultura a VCF ya impórtales nel to móvil.
5. Amesta un contautu inventáu de práutiques (id 99) y búscalu; llueu bórralu.
6. Fai un commit de prueba solo en GitLab y comprueba que llega a GitHub solo.
7. Executa `--buscar zzzznoexiste`: sale códigu 1. Úsalu nun `if` d'un script.

## 11. Solucionador de problemes 🔧

| Síntoma | Solución |
|---|---|
| «java: command not found» | Instala un JDK (`default-jdk`) o usa'l `.jar` con cualquier Java ≥17 instaláu. |
| «nun s'atopó datos_contactos.csv» | Dexa'l CSV xuntu al executable/jar, o pasa `--csv ruta`. El llanzador yá lo llocaliza. |
| Ensin resultaos | Prueba una pallabra más corta y ensin acentos: `--buscar policia`. |
| El `.exe` nun abre | Precises Windows 10/11 (win-x64). Pa compilar, instala'l .NET SDK 10 y usa `buscar-las-rozas.cmd`. |
| Un datu camudó na web | Edita `datos_contactos.csv` (§6), guarda en UTF-8 y fai commit con `scripts/mirror_push.sh`. |

## 12. Privacidá y bon usu

Solo hai cargos públicos y teléfonos de serviciu/centralina publicaos nel llistín
oficial de lasrozas.es. Si detectes un error (p. ex., un cambiu de conceyalía),
corrixe la fila cola URL oficial en `fuente` y xúbelu: l'espeyu propagarálu a
GitHub y GitLab.
