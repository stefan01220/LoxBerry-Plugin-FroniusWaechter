#!/bin/bash
# Fronius-Waechter - postupgrade
# command <ZUFALLSKENNUNG> <NAME> <FOLDER> <VERSION> <BASEFOLDER> <TEMPFOLDER>
#
# postinstall.sh laeuft beim Upgrade ohnehin und spielt die Zweitschrift
# zurueck. Hier werden nur Nebendateien eines abgebrochenen Schreibens
# abgeraeumt. Den Datenordner samt stand.json erhaelt upgrade_daten.sh.
# [upgrade_daten] Argumente des Installers festhalten und den Baustein laden; am Ende raeumt er den Stand
# [upgrade_daten] fuer den Abbruchfall ab.
UPGD_ORDNER="$3"; UPGD_WURZEL="$5"
[ -f "$(dirname "$0")/upgrade_daten.sh" ] && . "$(dirname "$0")/upgrade_daten.sh"

ARGV3=$3
ARGV5=$5
PFOLDER="${ARGV3:-froniuswaechter}"
BASE="${ARGV5:-$LBHOMEDIR}"
# 0.9.7 (fremder Pruefer F1): dieselbe Wurzelpruefung wie in preinstall.sh und preupgrade.sh. Bis 0.9.6 galt ohne
# Verzeichnis $SELF/../.., und das Abraeumen unten loeschte in einem fremden Baum (nachgestellt, Fall N1b).
if [ -z "$BASE" ] || [ ! -d "$BASE/config/plugins" ] || [ ! -d "$BASE/data/plugins" ] \
   || [ ! -f "$BASE/config/system/general.json" ]; then
    echo "<WARNING> Kein LoxBerry-Wurzelverzeichnis erkannt ('$BASE') - nichts abgeraeumt."
    exit 0
fi
case "$PFOLDER" in
    ''|.|*/*|*..*) echo "<WARNING> Unzulaessiger Ordnername '$PFOLDER' - nichts abgeraeumt."; exit 0 ;;
esac
rm -f "$BASE/config/plugins/$PFOLDER/froniuswaechter.json.tmp."* \
      "$BASE/config/plugins/$PFOLDER.backup.json.tmp."* \
      "$BASE/config/plugins/$PFOLDER.backup.json.neu."* 2>/dev/null
rm -f "$BASE/data/plugins/$PFOLDER.stand.json" 2>/dev/null
echo "<OK> postupgrade abgeschlossen. Einstellungen und der letzte Stand der Abrufe sind erhalten."
# [upgrade_daten] Alles ist zurueckgespielt: den Stand fuer den Abbruchfall abraeumen.
if command -v upgrade_daten_fertig >/dev/null 2>&1; then upgrade_daten_fertig "$UPGD_ORDNER" "$UPGD_WURZEL"; fi
exit 0
