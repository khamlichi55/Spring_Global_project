#!/bin/bash

echo "=========================================="
echo "État des Services E-commerce"
echo "=========================================="
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

check_port() {
    local port=$1
    local service=$2
    local url=$3
    
    if lsof -ti:$port > /dev/null 2>&1; then
        echo -e "${GREEN}✅ $service (port $port)${NC}"
        if [ -n "$url" ]; then
            if curl -s "$url" > /dev/null 2>&1; then
                echo "   🌐 Accessible: $url"
            else
                echo "   ⚠️  Port actif mais endpoint non accessible"
            fi
        fi
        return 0
    else
        echo -e "${RED}❌ $service (port $port) - Non démarré${NC}"
        return 1
    fi
}

echo "📊 Services:"
check_port 8761 "Discovery Service (Eureka)" "http://localhost:8761"
check_port 9999 "Config Service" "http://localhost:9999/actuator/health"
check_port 8880 "Gateway Service" "http://localhost:8880/actuator/health"
check_port 8081 "Customer Service" "http://localhost:8081/actuator/health"
check_port 8082 "Inventory Service" "http://localhost:8082/actuator/health"
check_port 8083 "Billing Service" "http://localhost:8083/actuator/health"

echo ""
echo "📊 Processus Spring Boot:"
SPRING_COUNT=$(ps aux | grep "spring-boot:run" | grep -v grep | wc -l | xargs)
echo "   Services actifs: $SPRING_COUNT"

echo ""
echo "🔗 URLs d'accès:"
echo "   Eureka Dashboard: http://localhost:8761"
echo "   Gateway: http://localhost:8880"
echo "   Customer Service: http://localhost:8081/api/customers"
echo "   Inventory Service: http://localhost:8082/api/products"
echo "   Billing Service: http://localhost:8083/api/bills"
echo ""

echo "🧪 Test rapide des APIs:"
echo "   curl http://localhost:8880/CUSTOMER-SERVICE/api/customers"
echo "   curl http://localhost:8880/INVENTORY-SERVICE/api/products"
echo "   curl http://localhost:8880/BILLING-SERVICE/bills/1"

