#!/usr/bin/env bash
# XML → HTML for mailman CVs
#   Swedish: ./convert-mailman.sh mailman.translated.sv-SE.xml  → mailman.sv.html
#   English: ./convert-mailman.sh                              → mailman.html
set -euo pipefail
cd "$(dirname "$0")"

XML="${1:-mailman.xml}"
XSL="mailman.xsl"
if [[ -n "${2:-}" ]]; then
  OUT="$2"
elif [[ "$XML" == *sv* ]]; then
  OUT="mailman.sv.html"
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
