#!/bin/bash

echo "=========================================="
echo "Arrêt des services E-commerce"
echo "=========================================="

# Fonction pour arrêter un service
stop_service() {
    local service_name=$1
    local pid_file="/tmp/${service_name}.pid"
    
    if [ -f "$pid_file" ]; then
        PID=$(cat "$pid_file")
        if ps -p $PID > /dev/null 2>&1; then
            echo "Arrêt de $service_name (PID: $PID)..."
            kill $PID
            rm "$pid_file"
            echo "✓ $service_name arrêté"
        else
            echo "⚠ $service_name n'est pas en cours d'exécution"
            rm "$pid_file"
        fi
    else
        echo "⚠ PID file non trouvé pour $service_name"
    fi
}

# Arrêter tous les services
stop_service "discovery-service"
stop_service "config-service"
stop_service "gateway-service"
stop_service "customer-service"
stop_service "inventory-service"
stop_service "billing-service"

# Nettoyer les processus Java restants (au cas où)
pkill -f "spring-boot:run" 2>/dev/null

echo ""
echo "Tous les services ont été arrêtés."

