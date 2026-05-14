#!/usr/bin/env bash

# Script para iniciar todos los servicios de PetShop

echo "🚀 Iniciando PetShop..."

# Iniciar Docker compose
echo "📦 Iniciando servicios de Docker..."
docker-compose up -d

# Esperar a que los servicios estén listos
echo "⏳ Esperando que los servicios estén listos..."
sleep 10

# Backend
echo "🔧 Configurando Backend..."
cd backend

# Instalar gemas
bundle install

# Crear y migrar base de datos
rails db:create
rails db:migrate

# Cargar datos de ejemplo
rails db:seed

# Iniciar Rails en segundo plano
rails s -p 3000 &
RAILS_PID=$!

# Iniciar Sidekiq en segundo plano
sidekiq -c 5 -v &
SIDEKIQ_PID=$!

cd ..

# Frontend
echo "⚛️  Configurando Frontend..."
cd frontend

# Instalar dependencias
npm install

# Iniciar el servidor de desarrollo
npm start &
REACT_PID=$!

cd ..

echo ""
echo "✅ ¡PetShop iniciado exitosamente!"
echo ""
echo "📍 URLs de acceso:"
echo "   - Frontend React: http://localhost:3000"
echo "   - Backend Rails API: http://localhost:3000/api/v1"
echo "   - Kafka UI: http://localhost:8080"
echo ""
echo "🛑 Para detener todos los servicios, ejecute:"
echo "   kill $RAILS_PID $SIDEKIQ_PID $REACT_PID"
echo "   docker-compose down"
