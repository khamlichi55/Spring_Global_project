#!/bin/bash

echo "=========================================="
echo "Démarrage des services E-commerce"
echo "=========================================="

# Couleurs pour les logs
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Fonction pour démarrer un service
start_service() {
    local service_name=$1
    local service_path=$2
    local port=$3
    local wait_time=$4
    
    echo -e "${YELLOW}Démarrage de $service_name sur le port $port...${NC}"
    cd "$service_path"
    mvn spring-boot:run > /tmp/${service_name}.log 2>&1 &
    echo $! > /tmp/${service_name}.pid
    echo -e "${GREEN}$service_name démarré (PID: $(cat /tmp/${service_name}.pid))${NC}"
    sleep $wait_time
}

# Vérifier que Maven est installé
if ! command -v mvn &> /dev/null; then
    echo "Erreur: Maven n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

# 1. Discovery Service (Eureka) - Port 8761
start_service "discovery-service" "discovery-service" "8761" "15"

# 2. Config Service - Port 9999
start_service "config-service" "config-service" "9999" "10"

# 3. Gateway Service - Port 8880
start_service "gateway-service" "gateway-service" "8880" "10"

# 4. Customer Service - Port 8081
start_service "customer-service" "customer-service" "8081" "10"

# 5. Inventory Service - Port 8082
start_service "inventory-service" "inventory-service" "8082" "10"

# 6. Billing Service - Port 8083
start_service "billing-service" "billing-service" "8083" "10"

echo ""
echo "=========================================="
echo -e "${GREEN}Tous les services sont en cours de démarrage${NC}"
echo "=========================================="
echo ""
echo "Services disponibles:"
echo "  - Discovery Service (Eureka): http://localhost:8761"
echo "  - Config Service: http://localhost:9999"
echo "  - Gateway Service: http://localhost:8880"
echo "  - Customer Service: http://localhost:8081"
echo "  - Inventory Service: http://localhost:8082"
echo "  - Billing Service: http://localhost:8083"
echo ""
echo "Pour arrêter tous les services, utilisez: ./stop-services.sh"
echo "Pour voir les logs: tail -f /tmp/{service-name}.log"
echo ""
echo "Note: Kafka n'est pas démarré. Les fonctionnalités Kafka sont désactivées."
echo "      Pour activer Kafka, démarrez d'abord Kafka avec: docker-compose -f docker-compose-kafka.yml up -d"

