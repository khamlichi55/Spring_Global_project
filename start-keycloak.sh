#!/bin/bash

echo "=========================================="
echo "Démarrage de Keycloak (Standalone)"
echo "=========================================="

# Vérifier si Keycloak est installé
KEYCLOAK_HOME="${KEYCLOAK_HOME:-$HOME/keycloak}"

if [ ! -d "$KEYCLOAK_HOME" ]; then
    echo "⚠️  Keycloak n'est pas installé dans $KEYCLOAK_HOME"
    echo ""
    echo "Pour installer Keycloak :"
    echo "1. Télécharger depuis : https://www.keycloak.org/downloads"
    echo "2. Extraire dans ~/keycloak"
    echo "3. Ou définir KEYCLOAK_HOME avec le chemin de votre installation"
    echo ""
    echo "Installation rapide :"
    echo "  cd ~/Downloads"
    echo "  wget https://github.com/keycloak/keycloak/releases/download/24.0.0/keycloak-24.0.0.tar.gz"
    echo "  tar -xzf keycloak-24.0.0.tar.gz"
    echo "  mv keycloak-24.0.0 ~/keycloak"
    exit 1
fi

if [ ! -f "$KEYCLOAK_HOME/bin/kc.sh" ]; then
    echo "❌ Script Keycloak non trouvé dans $KEYCLOAK_HOME/bin/kc.sh"
    exit 1
fi

# Vérifier si le port 8180 est déjà utilisé
if lsof -ti:8180 > /dev/null 2>&1; then
    echo "⚠️  Le port 8180 est déjà utilisé"
    echo "Arrêt du processus existant..."
    kill $(lsof -ti:8180)
    sleep 2
fi

# Vérifier Java
if ! command -v java &> /dev/null; then
    echo "❌ Java n'est pas installé. Veuillez installer Java 21+"
    exit 1
fi

JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt "21" ]; then
    echo "⚠️  Java version $JAVA_VERSION détectée. Keycloak nécessite Java 21+"
fi

echo "📂 Keycloak Home: $KEYCLOAK_HOME"
echo "🔌 Port: 8180"
echo "🌐 Realm: bdcc-realm"
echo ""
echo "🚀 Démarrage de Keycloak en mode développement..."
echo ""

cd "$KEYCLOAK_HOME"

# Démarrer Keycloak en mode dev
bin/kc.sh start-dev --http-port=8180 > /tmp/keycloak.log 2>&1 &

KEYCLOAK_PID=$!
echo $KEYCLOAK_PID > /tmp/keycloak.pid

echo "✅ Keycloak démarré (PID: $KEYCLOAK_PID)"
echo ""
echo "⏳ Attente du démarrage de Keycloak (10-15 secondes)..."
sleep 15

# Vérifier si Keycloak est accessible
if curl -s http://localhost:8180/realms/bdcc-realm/.well-known/openid-configuration > /dev/null 2>&1; then
    echo "✅ Keycloak est accessible !"
    echo ""
    echo "🌐 Console d'administration: http://localhost:8180"
    echo "👤 Username: admin"
    echo "🔑 Password: admin (mode dev)"
    echo ""
    echo "📋 Logs: tail -f /tmp/keycloak.log"
    echo "🛑 Pour arrêter: kill $KEYCLOAK_PID ou ./stop-keycloak.sh"
else
    echo "⚠️  Keycloak semble démarrer... Vérifiez les logs : tail -f /tmp/keycloak.log"
    echo "   Il peut falloir quelques secondes supplémentaires"
fi

