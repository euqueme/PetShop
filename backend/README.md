# PetShop Backend API

Backend de la tienda de artículos para mascotas construido con Rails 7, Kafka y Sidekiq.

## Características

- **API REST**: Endpoints para gestionar usuarios, categorías, productos y órdenes
- **Kafka Integration**: Sistema de eventos asincronos para procesamiento de órdenes en tiempo real
- **Sidekiq**: Cola de trabajos para procesamiento asincronos
- **PostgreSQL**: Base de datos relacional
- **Active Model Serializers**: Serialización de modelos a JSON

## Instalación

### Requisitos
- Ruby 3.2.0
- PostgreSQL
- Redis
- Kafka

### Pasos

```bash
cd backend
bundle install
```

### Configuración de Base de Datos

```bash
rails db:create
rails db:migrate
rails db:seed
```

### Configuración de Kafka

Asegúrate de tener Kafka corriendo en `localhost:9092`

```bash
# En una terminal
bin/kafka-server-start config/server.properties
```

### Iniciar el servidor

```bash
# Terminal 1 - Rails server
rails s -p 3000

# Terminal 2 - Sidekiq worker
sidekiq -c 5 -v

# Terminal 3 - Kafka consumer
rails console
> KafkaOrderConsumerJob.new.perform
```

## Endpoints API

### Users
- POST `/api/v1/users` - Crear usuario
- GET `/api/v1/users/:id` - Obtener usuario
- PATCH `/api/v1/users/:id` - Actualizar usuario

### Categories
- GET `/api/v1/categories` - Listar categorías
- GET `/api/v1/categories/:id` - Obtener categoría
- POST `/api/v1/categories` - Crear categoría
- PATCH `/api/v1/categories/:id` - Actualizar categoría
- DELETE `/api/v1/categories/:id` - Eliminar categoría

### Products
- GET `/api/v1/products` - Listar productos
- GET `/api/v1/products/:id` - Obtener producto
- POST `/api/v1/products` - Crear producto
- PATCH `/api/v1/products/:id` - Actualizar producto
- DELETE `/api/v1/products/:id` - Eliminar producto

### Orders
- GET `/api/v1/orders` - Listar órdenes
- GET `/api/v1/orders/:id` - Obtener orden
- POST `/api/v1/orders` - Crear orden
- PATCH `/api/v1/orders/:id/update_status` - Actualizar estado de orden

## Estructura del Proyecto

```
backend/
├── app/
│   ├── controllers/api/v1/
│   ├── models/
│   ├── serializers/
│   └── jobs/
├── config/
│   ├── kafka_service.rb
│   └── routes.rb
├── db/
│   └── migrate/
└── Gemfile
```

## Procesamiento de Órdenes con Kafka

Cuando se crea una orden:

1. Se envía un evento `order_created` a Kafka
2. Sidekiq recibe el evento y procesa la orden
3. Se actualiza el estado a `processing` y luego `completed`
4. Se envía un evento de notificación a través de Kafka
