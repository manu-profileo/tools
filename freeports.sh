#!/bin/bash

echo "Entrez les ports à libérer (séparés par des espaces) :"
read -r ports

for port in $ports; do
    echo "🔍 Recherche du processus sur le port $port..."
    pids=$(sudo lsof -t -i :$port)

    if [ -z "$pids" ]; then
        echo "✅ Aucun process n'utilise le port $port."
    else
        echo "⚠️ Le(s) process suivant(s) utilisent le port $port :"
        sudo lsof -i :$port

        echo -n "Voulez-vous les tuer ? (o/n) : "
        read -r rep
        if [[ "$rep" == "o" || "$rep" == "O" ]]; then
            sudo kill -9 $pids
            echo "💀 Process sur le port $port tué."
        else
            echo "⏭️ Port $port laissé tel quel."
        fi
    fi
done
