#!/bin/bash
# Double-clic depuis le Finder : démarre le petit serveur local si besoin, ouvre
# l'app dans le navigateur, et reste ouvert le temps de la partie.
# Fermer cette fenêtre (ou Ctrl-C) arrête le serveur.
cd "$(dirname "$0")" || exit 1
PORT=${PORT:-3000}          # PORT=3001 ./Quiz\ Party.command pour en lancer un second
URL="http://127.0.0.1:$PORT/"

# Déjà en route (lancement précédent, autre onglet) : on ouvre et on s'efface.
# -a : index.html contient deux octets de contrôle (séparateurs de hash), donc
# grep le prend pour du binaire et refuse de répondre sans ce drapeau.
if curl -fs --max-time 2 "$URL" 2>/dev/null | grep -qa "Quiz Party"; then
  echo "✅ Quiz Party tourne déjà — $URL"
  open "$URL"
  exit 0
fi

# Port occupé par autre chose : on le dit, plutôt que d'échouer en silence.
if lsof -nP -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; then
  echo "⚠️  Le port $PORT est occupé par une autre application :"
  lsof -nP -iTCP:$PORT -sTCP:LISTEN | tail -n +2
  echo
  read -r -p "Ferme cette application puis relance. [Entrée pour quitter] "
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "❌ python3 est introuvable. Installe les outils Xcode : xcode-select --install"
  read -r -p "[Entrée pour quitter] "
  exit 1
fi

# --bind 127.0.0.1 : local uniquement. L'API d'écriture de fichiers du Créateur
# exige une origine « sécurisée », et ça évite d'exposer la partie au wifi.
python3 -m http.server $PORT --bind 127.0.0.1 >/dev/null 2>&1 &
SRV=$!

# On ne tue QUE notre propre serveur, et seulement s'il tourne encore. Sans cette
# vérification, un $SRV mort dont le PID a été recyclé ferait tuer un processus
# étranger à l'extinction — c'est exactement comme ça qu'un serveur voisin est tombé.
cleanup() {
  if kill -0 "$SRV" 2>/dev/null && ps -o command= -p "$SRV" 2>/dev/null | grep -q "http\.server"; then
    kill "$SRV" 2>/dev/null
  fi
}
trap cleanup EXIT INT TERM

# On n'ouvre le navigateur qu'une fois le serveur prêt (sinon : page d'erreur).
READY=0
for _ in $(seq 1 40); do
  curl -fs --max-time 1 "$URL" >/dev/null 2>&1 && { READY=1; break; }
  kill -0 "$SRV" 2>/dev/null || break        # le serveur est mort en route : inutile d'attendre
  sleep 0.25
done

if [ "$READY" != "1" ]; then
  echo "❌ Le serveur n'a pas démarré sur le port $PORT."
  echo "   Essaie un autre port :  PORT=3001 ./Quiz\\ Party.command"
  read -r -p "[Entrée pour quitter] "
  exit 1
fi

open "$URL"
echo "🎉 Quiz Party — $URL"
echo
echo "Garde cette fenêtre ouverte pendant la partie."
echo "Ferme-la (ou Ctrl-C) pour arrêter le serveur."
wait "$SRV"
