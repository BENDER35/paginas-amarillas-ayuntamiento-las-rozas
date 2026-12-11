#!/bin/bash
# Prueba automática: Java (Linux) y .NET (donde haya SDK). Sale con código !=0 si algo falla.
set -u
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
export PAGINAS_LASROZAS_CSV="$DIR/datos_contactos.csv"
FALLOS=0
LOG=/tmp/paginas-lasrozas-prueba.log

ok()   { echo "PASS $1"; }
fail() { echo "FAIL $1"; sed 's/^/    /' "$LOG" 2>/dev/null | head -n 20; FALLOS=$((FALLOS+1)); }

ejecuta() { local n="$1"; shift; if "$@" >"$LOG" 2>&1; then ok "$n"; else fail "$n"; fi; }
ejecuta_grep() { local n="$1" p="$2"; shift 2; if "$@" >"$LOG" 2>&1 && grep -qi "$p" "$LOG"; then ok "$n"; else fail "$n"; fi; }

echo "== Compilar Java =="
javac -encoding UTF-8 -d java java/PaginasAmarillasLasRozas.java >"$LOG" 2>&1 || fail "compilar Java"

ejecuta       "java --version" java -cp java PaginasAmarillasLasRozas --version
ejecuta       "java --probar (interna)" java -cp java PaginasAmarillasLasRozas --probar
ejecuta       "java --listar" java -cp java PaginasAmarillasLasRozas --listar
ejecuta_grep  "java --buscar movilidad" "Movilidad" java -cp java PaginasAmarillasLasRozas --buscar movilidad
ejecuta       "java --buscar DEPORTES (mayúsculas)" java -cp java PaginasAmarillasLasRozas --buscar DEPORTES
ejecuta_grep  "java --persona 'José de la Uz' (sin acento)" "Uz" java -cp java PaginasAmarillasLasRozas --persona "José de la Uz"
ejecuta       "java --persona 'Ignacio Campo'" java -cp java PaginasAmarillasLasRozas --persona "Ignacio Campo"
ejecuta       "java --categoria Cultura" java -cp java PaginasAmarillasLasRozas --categoria Cultura
ejecuta       "java --telefono 91757" java -cp java PaginasAmarillasLasRozas --telefono 91757
ejecuta_grep  "java --detalle 1" "Plaza Mayor" java -cp java PaginasAmarillasLasRozas --detalle 1
ejecuta       "java exportar json" java -cp java PaginasAmarillasLasRozas --buscar rozas --exportar json /tmp/paginas-lasrozas.json
if [ -s /tmp/paginas-lasrozas.json ] && grep -q nombre /tmp/paginas-lasrozas.json; then ok "json contiene datos"; else echo "FAIL json contiene datos"; FALLOS=$((FALLOS+1)); fi
ejecuta       "java exportar vcf" java -cp java PaginasAmarillasLasRozas --exportar vcf /tmp/paginas-lasrozas.vcf
if grep -q VCARD /tmp/paginas-lasrozas.vcf 2>/dev/null; then ok "vcf contiene VCARD"; else echo "FAIL vcf contiene VCARD"; FALLOS=$((FALLOS+1)); fi

java -cp java PaginasAmarillasLasRozas --buscar zzzznoexiste >"$LOG" 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> sale 1" || fail "java sin resultados -> sale 1"
java -cp java PaginasAmarillasLasRozas --inventado >"$LOG" 2>&1;        [ $? -eq 2 ] && ok "java opción desconocida -> sale 2" || fail "java opción desconocida -> sale 2"
printf '1\n0\n' | java -cp java PaginasAmarillasLasRozas >"$LOG" 2>&1;  [ $? -eq 0 ] && ok "java interactivo (tubería 1+0)" || fail "java interactivo (tubería 1+0)"
ejecuta       "lanzador paginas-amarillas-las-rozas.sh" ./paginas-amarillas-las-rozas.sh --buscar Biblioteca

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET =="
  ejecuta "dotnet build" dotnet build dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --nologo -v q
  ejecuta       "dotnet --probar (interna)" dotnet run --project dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --no-build -- --probar
  ejecuta_grep  "dotnet --buscar movilidad" "Movilidad" dotnet run --project dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --no-build -- --buscar movilidad
  ejecuta       "dotnet --persona 'Ignacio Campo'" dotnet run --project dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --no-build -- --persona "Ignacio Campo"
  ejecuta       "dotnet --listar" dotnet run --project dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --no-build -- --listar
  ejecuta       "dotnet exportar json" dotnet run --project dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj --no-build -- --exportar json /tmp/paginas-lasrozas-dotnet.json
else
  echo "AVISO: dotnet no está instalado; se omite .NET."
fi

echo
if [ "$FALLOS" -eq 0 ]; then echo "RESULTADO: TODO CORRECTO ✔"; else echo "RESULTADO: $FALLOS FALLO(S) ✘"; exit 1; fi
