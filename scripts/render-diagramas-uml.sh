#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root="$PWD"
jar="${1:-${PLANTUML_JAR:-plantuml.jar}}"
case "$jar" in /*) ;; *) jar="$root/$jar";; esac
test -f "$jar" || { echo "PlantUML JAR não encontrado: $jar" >&2; exit 1; }
for dir in casos-de-uso atividades; do
  mkdir -p "$root/figuras/diagramas/$dir"
  for puml in "$root/docs/diagrams/$dir/"*.puml; do
    test -f "$puml"
    java -Djava.awt.headless=true -jar "$jar" -charset UTF-8 -failfast2 -tpng -o "$root/figuras/diagramas/$dir" "$puml"
    test -s "$root/figuras/diagramas/$dir/$(basename "$puml" .puml).png"
  done
done
