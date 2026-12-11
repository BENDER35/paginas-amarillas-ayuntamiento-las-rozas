#!/bin/bash
# Crea PaginasAmarillasAytoLasRozas-v<VERSION>.zip listo para adjuntar a una release.
# Uso: bash scripts/crear_release.sh [version]   (por defecto: 1.0.0)
set -e
VERSION="${1:-1.0.0}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
STAGE="dist/stage-v$VERSION"
ZIP="dist/PaginasAmarillasAytoLasRozas-v$VERSION.zip"
rm -rf "$STAGE"

bash scripts/compilar.sh
mkdir -p "$STAGE/bin" "$STAGE/java" "$STAGE/dotnet/PaginasAmarillasAytoLasRozas" "$STAGE/scripts" "$STAGE/tests" "$STAGE/docs" "$STAGE/.github/workflows"

# Documentación y datos (raíz)
cp README*.md Guia_*.md LICENSE datos_contactos.csv "$STAGE/"
cp paginas-amarillas-las-rozas.sh buscar-las-rozas.cmd buscar-las-rozas.ps1 "$STAGE/"
# Código fuente
cp java/PaginasAmarillasLasRozas.java "$STAGE/java/"
cp dotnet/PaginasAmarillasAytoLasRozas/Program.cs dotnet/PaginasAmarillasAytoLasRozas/PaginasAmarillasAytoLasRozas.csproj "$STAGE/dotnet/PaginasAmarillasAytoLasRozas/"
cp scripts/*.sh "$STAGE/scripts/"
cp tests/probar.sh "$STAGE/tests/"
cp docs/*.md "$STAGE/docs/" 2>/dev/null || true
cp .github/workflows/*.yml "$STAGE/.github/workflows/"
cp .gitlab-ci.yml "$STAGE/"
# Binarios
cp dist/PaginasAmarillasLasRozas.jar "$STAGE/bin/"
cp dist/PaginasAmarillasLasRozas.jar "$STAGE/PaginasAmarillasLasRozas.jar"
if [ -f dist/win-x64/PaginasAmarillasAytoLasRozas.exe ]; then
  cp dist/win-x64/PaginasAmarillasAytoLasRozas.exe "$STAGE/bin/"
  cp dist/win-x64/PaginasAmarillasAytoLasRozas.exe "$STAGE/PaginasAmarillasAytoLasRozas.exe"
fi
cp datos_contactos.csv "$STAGE/bin/" 2>/dev/null || true

cat > "$STAGE/LEEME_RELEASE.txt" <<EOF
Páginas Amarillas del Ayuntamiento de Las Rozas de Madrid v$VERSION
=====================================================
Linux (Java):  ./paginas-amarillas-las-rozas.sh        (o: java -jar PaginasAmarillasLasRozas.jar --listar)
Windows (.NET): buscar-las-rozas.cmd                   (o: PaginasAmarillasAytoLasRozas.exe --listar)
Datos:           datos_contactos.csv  (debe quedar junto a los ejecutables)
Guía:            Guia_espanol.md (también EN / Euskera / Bable)
Prueba rápida:   --probar   Ejemplo: --buscar movilidad
Verifica siempre los datos en https://lasrozas.es antes de un uso oficial.
EOF

# Sumas de comprobación de los binarios
( cd "$STAGE" && sha256sum bin/PaginasAmarillasLasRozas.jar bin/PaginasAmarillasAytoLasRozas.exe datos_contactos.csv > CHECKSUMS_SHA256.txt 2>/dev/null || sha256sum bin/PaginasAmarillasLasRozas.jar datos_contactos.csv > CHECKSUMS_SHA256.txt )

rm -f "$ZIP"
(cd dist && zip -r -q "PaginasAmarillasAytoLasRozas-v$VERSION.zip" "stage-v$VERSION")
sha256sum "$ZIP" > "$ZIP.sha256"
echo "Creado: $ZIP"
ls -lh "$ZIP"
