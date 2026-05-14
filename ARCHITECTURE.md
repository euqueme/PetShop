# Arquitectura de PetShop

## Flujo de Datos

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENTE (NAVEGADOR)                       │
│                       React App (3001)                           │
└────────────────────┬──────────────────────────────────────────────┘
                     │
                     │ HTTP/REST
                     │
        ┌────────────▼──────────────┐
        │   NGINX (Reverse Proxy)   │
        │       (puerto 80)         │
        └────────────┬──────────────┘
                     │
        ┌────────────▼────────────────────────────────┐
        │         RAILS API SERVER                    │
        │     (http://localhost:3000)                │
        │                                             │
        │  - User Management                         │
        │  - Product CRUD                            │
        │  - Category CRUD                           │
        │  - Order Processing                        │
        │  - Kafka Event Producer                    │
        └────────────┬──────────────────┬────────────┘
                     │                  │
        ┌────────────▼─────┐   ┌────────▼──────────┐
        │   PostgreSQL     │   │  Redis (Cache)   │
        │  (puerto 5432)   │   │  (puerto 6379)   │
        └──────────────────┘   └─────────────────┘
                     │
                     │ Kafka Events
                     │
        ┌────────────▼─────────────────────┐
        │    KAFKA MESSAGE BROKER          │
        │    (puerto 9092)                 │
        │                                  │
        │  Topics:                         │
        │  - products (eventos)            │
        │  - orders (eventos)              │
        │  - order_notifications          │
        └────────────┬─────────────────────┘
                     │
        ┌────────────▼─────────────────────┐
        │    SIDEKIQ WORKER                │
        │  (background jobs processing)    │
        │                                  │
        │  - ProcessOrderJob              │
        │  - KafkaOrderConsumerJob        │
        │  - Stripe Payment (mock)        │
        └──────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│              KAFKA UI (Monitoring)                              │
│            (http://localhost:8080)                             │
└─────────────────────────────────────────────────────────────────┘
```

## Componentes

### Frontend (React)
- **Header**: Navegación, carrito, login
- **ProductsPage**: Listado de productos
- **CartPage**: Carrito de compras
- **LoginPage**: Autenticación
- **OrdersPage**: Historial de órdenes
- **Store (Zustand)**: Gestión de estado global

### Backend (Rails API)
- **Models**: User, Category, Product, Order, OrderItem
- **Controllers**: API REST endpoints
- **Serializers**: JSON responses
- **Jobs**: Sidekiq workers
- **Services**: KafkaService

### Database (PostgreSQL)
- users
- categories
- products
- orders
- order_items

### Message Queue (Kafka)
- Escalabilidad para múltiples clientes
- Procesamiento asincrónico
- Desacoplamiento de servicios

### Cache (Redis)
- Sesiones
- Cache de datos
- Cola de Sidekiq

## Flujo de Compra

```
1. Cliente navega productos
   ↓
2. Agrega al carrito (estado local)
   ↓
3. Procede al pago
   ↓
4. POST /api/v1/orders
   ↓
5. Backend crea orden
   ↓
6. Envía evento a Kafka
   ↓
7. Sidekiq consume evento
   ↓
8. Procesa orden asincronamente
   ↓
9. Simula pago (2 segundos)
   ↓
10. Actualiza estado a "completed"
   ↓
11. Envía notificación a Kafka
   ↓
12. Cliente ve actualización
```

## Escalabilidad

### Manejo de Múltiples Clientes

```
┌─────────────┐
│  Cliente 1  │
└──────┬──────┘
       │
┌──────┴──────┐
│   NGINX     │ (Load Balancer)
└──────┬──────┘
       │
    ┌──┴──┬──┬──┐
    │     │  │  │
┌───▼──┐┌─▼──┐┌─▼──┐
│API 1 ││API 2││API 3│
└───┬──┘└─┬──┘└─┬──┘
    │     │    │
    └─────┼────┴─────────────┐
          │                  │
    ┌─────▼────────────┐  ┌──▼────────────┐
    │   PostgreSQL     │  │  Redis Cache  │
    │  (replicación)   │  │  (cluster)    │
    └──────────────────┘  └───────────────┘
    
    ┌────────────────────────────────┐
    │    Kafka (Cluster)             │
    │ Múltiples particiones          │
    │ Replicación de topics          │
    └────────┬───────────────────────┘
             │
    ┌────────▼───────────────────────┐
    │  Sidekiq Workers (Escalable)   │
    │  - Worker 1, 2, 3, ...         │
    │  - Procesamiento paralelo      │
    └────────────────────────────────┘
```

## Seguridad

- JWT tokens para autenticación
- CORS configurado
- Validación de inputs
- Rate limiting
- HTTPS en producción
- Secrets en variables de entorno

## Deployment

### Desarrollo
- Docker Compose (local)
- Hot reload

### Producción
- Docker containers
- Kubernetes (opcional)
- Load balancer
- CDN para static files
- SSL/TLS certificates
