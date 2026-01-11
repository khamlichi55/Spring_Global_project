#!/bin/bash

echo "Arrêt de Keycloak..."

PID_FILE="/tmp/keycloak.pid"

if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p $PID > /dev/null 2>&1; then
        echo "Arrêt de Keycloak (PID: $PID)..."
        kill $PID
        rm "$PID_FILE"
        echo "✅ Keycloak arrêté"
    else
        echo "⚠️  Keycloak n'est pas en cours d'exécution"
        rm "$PID_FILE"
    fi
else
    # Essayer de trouver et arrêter Keycloak par le port
    PID=$(lsof -ti:8180 2>/dev/null)
    if [ -n "$PID" ]; then
        echo "Arrêt de Keycloak trouvé sur le port 8180 (PID: $PID)..."
        kill $PID
        echo "✅ Keycloak arrêté"
    else
        echo "⚠️  Keycloak n'est pas en cours d'exécution"
    fi
fi

