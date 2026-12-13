#!/usr/bin/env bash
# Gera os PNGs de arquitetura e modelo de domínio usados pelo relatório.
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
for diagram in arquitetura modelo-dominio; do
  source="docs/diagrams/$diagram.puml"
  target="figuras/$diagram.png"
  java -Djava.awt.headless=true -jar "$JAR" -charset UTF-8 -failfast2 -tpng -o "$ROOT/figuras" "$ROOT/$source"
  test -s "$target"
  printf '%s -> %s\n' "$source" "$target"
done
