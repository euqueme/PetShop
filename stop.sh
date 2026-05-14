#!/bin/bash

# Script para detener todos los servicios de PetShop

echo "🛑 Deteniendo PetShop..."

# Detener contenedores de Docker
docker-compose down

echo "✅ Todos los servicios han sido detenidos"
