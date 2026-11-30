#!/usr/bin/env bash
# Compile le war, le copie dans Tomcat, démarre Tomcat et affiche catalina.out.
# Ctrl+C arrête Tomcat (shutdown.sh).
set -euo pipefail
cd "$(dirname "$0")"
TOMCAT_DIR="${CATALINA_HOME:-${TOMCAT_HOME:-/home/angeli/MesLogiciels/runnables/server/Tomcat}}"
if [[ -z "$TOMCAT_DIR" || ! -d "$TOMCAT_DIR/webapps" ]]; then
  echo "Erreur : Tomcat introuvable, définis CATALINA_HOME ou TOMCAT_HOME" >&2
  exit 1
fi
mvn -q package
# Copie sous un nom temporaire puis renommage : Tomcat ne voit jamais un war à moitié copié.
cp target/medic.war "$TOMCAT_DIR/webapps/.medic.war.tmp"
mv -f "$TOMCAT_DIR/webapps/.medic.war.tmp" "$TOMCAT_DIR/webapps/medic.war"
echo "Déployé : http://localhost:8080/medic/"

LOG="$TOMCAT_DIR/logs/catalina.out"
touch "$LOG"
# tail lancé avant startup.sh pour ne rater aucune ligne du démarrage.
tail -n 0 -f "$LOG" &
TAIL_PID=$!

arreter() {
  trap - INT TERM
  echo
  echo "Arrêt de Tomcat..."
  "$TOMCAT_DIR/bin/shutdown.sh" || true
  kill "$TAIL_PID" 2>/dev/null || true
  exit 0
}
trap arreter INT TERM

"$TOMCAT_DIR/bin/startup.sh"
wait "$TAIL_PID"
