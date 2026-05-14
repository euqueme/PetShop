# PetShop - Guía de Desarrollo y Deployment

## Desarrollo Local

### Requisitos Previos
- Docker y Docker Compose
- Ruby 3.2.0 (para desarrollo sin Docker)
- Node.js 16+ (para desarrollo sin Docker)
- Git

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <repository-url>
   cd PetShop
   ```

2. **Copiar archivos de configuración**
   ```bash
   cp backend/.env.example backend/.env
   cp frontend/.env.example frontend/.env
   ```

3. **Iniciar Docker Compose**
   ```bash
   docker-compose up -d
   ```

4. **Configurar el Backend**
   ```bash
   cd backend
   bundle install
   rails db:create
   rails db:migrate
   rails db:seed
   rails s -p 3000
   ```

5. **Configurar el Frontend** (en otra terminal)
   ```bash
   cd frontend
   npm install
   npm start
   ```

### Comandos Útiles

#### Backend
```bash
# Crear usuario admin
rails console
User.create!(email: 'admin@example.com', name: 'Admin', password: 'admin123', role: :admin)

# Ver logs
tail -f log/development.log

# Ejecutar tests
rails test

# Generar migración
rails generate migration MigrationName
```

#### Frontend
```bash
# Build para producción
npm run build

# Ejecutar tests
npm test

# Lint y formato
npm run lint
```

#### Kafka
```bash
# Ver topics
docker exec petshop_kafka kafka-topics --list --bootstrap-server localhost:9092

# Ver mensajes de un topic
docker exec petshop_kafka kafka-console-consumer --bootstrap-server localhost:9092 --topic orders --from-beginning

# Crear un topic
docker exec petshop_kafka kafka-topics --create --bootstrap-server localhost:9092 --topic nuevo-topic --partitions 1 --replication-factor 1
```

## Deployment

### Deployment en Heroku

1. **Instalar Heroku CLI**
   ```bash
   curl https://cli-assets.heroku.com/install.sh | sh
   ```

2. **Login en Heroku**
   ```bash
   heroku login
   ```

3. **Crear aplicación**
   ```bash
   heroku create petshop-app
   ```

4. **Agregar addons**
   ```bash
   heroku addons:create heroku-postgresql:standard-0
   heroku addons:create heroku-redis:premium-0
   ```

5. **Configurar variables de entorno**
   ```bash
   heroku config:set RAILS_ENV=production
   heroku config:set RAILS_MASTER_KEY=<your-master-key>
   ```

6. **Hacer push a Heroku**
   ```bash
   git push heroku main
   ```

7. **Ejecutar migraciones**
   ```bash
   heroku run rails db:migrate
   heroku run rails db:seed
   ```

### Deployment con Docker

1. **Build de imagen Docker para Backend**
   ```bash
   cd backend
   docker build -t petshop-backend .
   ```

2. **Build de imagen Docker para Frontend**
   ```bash
   cd frontend
   docker build -t petshop-frontend .
   ```

3. **Ejecutar con Docker**
   ```bash
   docker run -p 3000:3000 petshop-backend
   docker run -p 3001:3000 petshop-frontend
   ```

## Testing

### Backend Tests

```bash
cd backend
rails test

# Tests específicos
rails test test/models/user_test.rb
rails test test/controllers/api/v1/products_controller_test.rb

# Con cobertura
rails test -- --with-coverage
```

### Frontend Tests

```bash
cd frontend
npm test

# Test específico
npm test ProductCard.test.js

# Con cobertura
npm test -- --coverage
```

## Monitoreo

### Verificar estado de servicios

```bash
# Backend
curl http://localhost:3000/api/v1/products

# Frontend
open http://localhost:3000

# Kafka UI
open http://localhost:8080

# Redis
redis-cli ping
```

## Troubleshooting

### Puerto 3000 en uso
```bash
lsof -i :3000
kill -9 <PID>
```

### Base de datos no se conecta
```bash
rails db:drop
rails db:create
rails db:migrate
```

### Limpiar caché de Redis
```bash
redis-cli FLUSHALL
```

### Reiniciar Kafka
```bash
docker-compose restart kafka
```

## Variables de Entorno Importantes

### Backend
- `DATABASE_URL`: Conexión a PostgreSQL
- `REDIS_URL`: Conexión a Redis
- `KAFKA_BROKER`: Broker de Kafka
- `RAILS_MASTER_KEY`: Clave maestra de Rails

### Frontend
- `REACT_APP_API_URL`: URL de la API
- `REACT_APP_ENVIRONMENT`: Ambiente (development/production)

## Performance Tips

1. **Backend**: Usar índices en BD para queries frecuentes
2. **Frontend**: Lazy loading de componentes
3. **Kafka**: Ajustar número de particiones según carga
4. **Redis**: Configurar TTL apropiado para cache

## Security

1. Usar HTTPS en producción
2. Validar inputs del usuario
3. Usar tokens JWT para autenticación
4. Limitar rate de API calls
5. Mantener secretos en variables de entorno

## Documentation

- [Rails Documentation](https://guides.rubyonrails.org)
- [React Documentation](https://react.dev)
- [Kafka Documentation](https://kafka.apache.org/documentation)
- [Docker Documentation](https://docs.docker.com)
