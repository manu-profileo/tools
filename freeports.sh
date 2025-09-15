#!/bin/bash

echo "Entrez les ports à libérer (séparés par des espaces) :"
read -r ports

for port in $ports; do
    echo "🔍 Recherche du processus en LISTEN sur le port $port..."
    # Récupérer uniquement les PIDs en LISTEN
    pids=$(sudo lsof -t -iTCP:$port -sTCP:LISTEN)

    if [ -z "$pids" ]; then
        echo "✅ Aucun process en LISTEN sur le port $port."
    else
        echo "⚠️ Le(s) process suivant(s) écoutent sur le port $port :"
        sudo lsof -nP -iTCP:$port -sTCP:LISTEN

        echo -n "Voulez-vous les tuer ? [O/n] : "
        read -r rep

        # Si rien saisi ou 'o'/'O' -> tuer
        if [[ -z "$rep" || "$rep" =~ ^[oO]$ ]]; then
            sudo kill -9 $pids
            echo "💀 Process en LISTEN sur le port $port tué."
        else
            echo "⏭️ Port $port laissé tel quel."
        fi
    fi
done
