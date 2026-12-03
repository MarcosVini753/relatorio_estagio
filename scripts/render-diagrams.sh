#!/usr/bin/env bash
# Gera PNGs mantendo a hierarquia dos arquivos PlantUML.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
JAR="${PLANTUML_JAR:-$ROOT/plantuml.jar}"
if [[ ! -f "$JAR" ]]; then
  printf 'Defina PLANTUML_JAR com o caminho para plantuml.jar.\n' >&2
  exit 1
fi
command -v java >/dev/null
command -v dot >/dev/null
cd "$ROOT"
while IFS= read -r -d '' source; do
  relative="${source#docs/diagrams/}"
  target="figuras/${relative%.puml}.png"
  output="$(dirname "$ROOT/$target")"
  mkdir -p "$output"
  java -Djava.awt.headless=true -jar "$JAR" -charset UTF-8 -failfast2 -tpng -o "$output" "$ROOT/$source"
  test -s "$target"
  printf '%s -> %s\n' "$source" "$target"
done < <(find docs/diagrams -type f -name '*.puml' -print0 | sort -z)
