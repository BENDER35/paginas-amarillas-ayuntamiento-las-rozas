#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Las Rozas de Madrid — lanzador Linux (Java)
# Uso: ./paginas-amarillas-las-rozas.sh [--buscar movilidad | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_LASROZAS_CSV="${PAGINAS_LASROZAS_CSV:-$DIR/datos_contactos.csv}"

JAR="$DIR/dist/PaginasAmarillasLasRozas.jar"
if [ -f "$JAR" ]; then
  exec java -jar "$JAR" "$@"
fi

SRC="$DIR/java/PaginasAmarillasLasRozas.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasLasRozas.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasLasRozas.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasLasRozas "$@"
