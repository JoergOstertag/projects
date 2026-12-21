#!/usr/bin/env bash
#
# get-result-files.sh                           # Ergebnisdateien vom Scanner
#                                               #   nach img/ holen
# get-result-files.sh 3d-scanner.local          # anderen Rechnernamen/IP nehmen
# SCANNER_HOST=192.0.2.10 get-result-files.sh   # Adresse aus der Umgebung
# get-result-files.sh --help                    # Kurzhilfe
# get-result-files.sh --man                     # ausfuehrliche Beschreibung
#
# Ausfuehrliche Beschreibung: get-result-files.sh --man
#--man--
#
# BESCHREIBUNG
#   Holt die vom 3D-Scanner erzeugten Ergebnisdateien (roomLayout.svg,
#   scan-3D.scad, distanceGraph.svg, scan.csv) ueber dessen Webserver und
#   legt sie im Unterverzeichnis img/ ab. Ein Fehler beim Laden bricht ab,
#   damit keine HTML-Fehlerseite als Ergebnisdatei liegen bleibt.
#
#   Die Adresse des Scanners steht NICHT in diesem Repository: Rechnernamen
#   und IP-Adressen eines privaten Netzes gehoeren nicht in ein
#   oeffentliches Repository. Sie wird in dieser Reihenfolge gesucht:
#     1. erstes Argument
#     2. Umgebungsvariable SCANNER_HOST
#     3. Konfigurationsdatei 3d-scanner/host in $CLAUDE_CONFIG_DIR,
#        ~/bin/config, ~/bin/claude/config (alter Ort) oder
#        ${XDG_CONFIG_HOME:-~/.config} - erste nicht leere Zeile,
#        "#" leitet einen Kommentar ein
#     4. Vorgabe 3d-scanner.local - der mDNS-Name aus config.h
#        (MDNS_NAME); je nach Router auch als 3d-scanner.fritz.box
#
# RUECKGABEWERTE
#   0  alle Dateien geholt, oder --help/--man
#   1  eine Datei liess sich nicht laden
#   2  falscher Aufruf
#
# PLATTFORM
#   Ubuntu/Linux und Cygwin; braucht bash und curl.

set -u

selbst="$0"

kopfkommentar() {   # Kopfkommentar ohne "#", bis zur Marke oder ganz
    sed -n '2,/^[^#]/p' "$selbst" | sed -e '/^[^#]/d' -e 's/^#//' -e 's/^ //' \
        | if [ "${1:-kurz}" = "kurz" ]; then sed -n '1,/^--man--$/p' \
            | sed '/^--man--$/d'; else sed '/^--man--$/d'; fi
}

hilfe() { kopfkommentar kurz; }

handbuch() {
    if [ -t 1 ]; then kopfkommentar lang | ${PAGER:-less}; else kopfkommentar lang; fi
}

host=""
case "${1:-}" in
    -h|--help) hilfe; exit 0 ;;
    --man)     handbuch; exit 0 ;;
    -*)        echo "Unbekannte Option: $1" >&2; hilfe >&2; exit 2 ;;
    "")        ;;
    *)         host="$1" ;;
esac
if [ $# -gt 1 ]; then
    echo "Zu viele Argumente" >&2; hilfe >&2; exit 2
fi

# Adresse: Argument, Umgebung, Konfigurationsdatei, mDNS-Vorgabe (siehe --man)
[ -z "$host" ] && host="${SCANNER_HOST:-}"
if [ -z "$host" ]; then
    for verzeichnis in "${CLAUDE_CONFIG_DIR:-}" "$HOME/bin/config" \
                       "$HOME/bin/claude/config" \
                       "${XDG_CONFIG_HOME:-$HOME/.config}"; do
        [ -n "$verzeichnis" ] || continue
        datei="$verzeichnis/3d-scanner/host"
        [ -r "$datei" ] || continue
        host=$(sed -e 's/\r$//' -e 's/#.*//' -e 's/[[:space:]]//g' "$datei" \
               | grep -m1 . || true)
        [ -n "$host" ] && break
    done
fi
[ -z "$host" ] && host="3d-scanner.local"

mkdir -p img
for file in roomLayout.svg scan-3D.scad distanceGraph.svg scan.csv; do
    echo "=======> $file"
    if ! curl -fsS "http://$host/$file" -o "img/$file"; then
        echo "FEHLER: $file nicht von http://$host/ geholt" >&2
        exit 1
    fi
done
