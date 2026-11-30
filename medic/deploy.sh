#!/usr/bin/env bash
# Compile le war et le copie dans le Tomcat (rechargement automatique si Tomcat tourne).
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
