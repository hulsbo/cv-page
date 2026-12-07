#!/usr/bin/env bash
# Build mailman.html from mailman.xml + mailman.xsl
set -euo pipefail
cd "$(dirname "$0")"

XML="${1:-mailman.xml}"
XSL="mailman.xsl"
# Default output: mailman.html, or mailman.sv.html when input is mailman.sv.xml
if [[ -n "${2:-}" ]]; then
  OUT="$2"
elif [[ "$XML" == *.sv.xml ]]; then
  OUT="${XML%.xml}.html"
else
  OUT="mailman.html"
fi

if command -v saxon >/dev/null 2>&1; then
  saxon -s:"$XML" -xsl:"$XSL" -o:"$OUT"
elif command -v java >/dev/null 2>&1 && [[ -n "${SAXON_JAR:-}" ]]; then
  java -jar "$SAXON_JAR" -s:"$XML" -xsl:"$XSL" -o:"$OUT"
else
  echo "Need Saxon on PATH (or SAXON_JAR). xsltproc is XSLT 1.0 only." >&2
  exit 1
fi

echo "Wrote $OUT from $XML"
