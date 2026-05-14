# PetShop - Tienda de Artículos para Mascotas

Aplicación completa de una tienda de artículos para mascotas utilizando Rails como backend, React como frontend, e integración con Kafka para el procesamiento asincrónico de órdenes.

## Caputras

![alt text](image.png)

![alt text](image-1.png)

## Características Principales

### Backend (Rails)
- API REST completa para gestionar productos, categorías, usuarios y órdenes
- Integración con Kafka para procesamiento asincrónico de eventos
- Sidekiq para trabajos en segundo plano
- PostgreSQL como base de datos
- Manejo de stock de productos
- Validación de datos

### Frontend (React)
- Interfaz moderna y responsiva con Tailwind CSS
- Gestión de estado con Zustand
- Carrito de compras funcional
- Autenticación de usuarios
- Visualización de órdenes
- Sistema de notificaciones

### Kafka Integration
- Eventos de creación de productos
- Eventos de creación de órdenes
- Eventos de actualización de estado
- Notificaciones de órdenes completadas
- Sistema escalable para múltiples clientes

## Estructura del Proyecto

```
PetShop/
├── backend/              # Rails API
│   ├── app/
│   │   ├── models/       # Modelos de datos
│   │   ├── controllers/  # Controladores de API
│   │   ├── serializers/  # Serializadores JSON
│   │   └── jobs/         # Trabajos de Sidekiq
│   ├── config/           # Configuración de Rails
│   ├── db/               # Migraciones de BD
│   ├── Gemfile           # Dependencias de Ruby
│   └── README.md
│
├── frontend/             # React App
│   ├── src/
│   │   ├── components/   # Componentes reutilizables
│   │   ├── pages/        # Páginas de la aplicación
│   │   ├── services/     # Servicios de API
│   │   ├── store/        # Estado global (Zustand)
│   │   ├── App.jsx       # Aplicación principal
│   │   └── index.js      # Entrada de la aplicación
│   ├── public/           # Archivos estáticos
│   ├── package.json      # Dependencias de Node
│   └── README.md
│
└── docker-compose.yml    # Configuración de servicios
```

## Instalación Rápida

### 1. Clonar el repositorio

```bash
cd PetShop
```

### 2. Iniciar servicios con Docker

```bash
docker-compose up -d
```

Esto iniciará:
- PostgreSQL (puerto 5432)
- Redis (puerto 6379)
- Zookeeper (puerto 2181)
- Kafka (puerto 9092)
- Kafka UI (http://localhost:8080)

### 3. Configurar el Backend

```bash
cd backend

# Instalar dependencias
bundle install

# Crear base de datos
rails db:create
rails db:migrate

# Cargar datos de ejemplo (opcional)
rails db:seed

# Iniciar el servidor Rails
rails s -p 3000

# En otra terminal, iniciar Sidekiq
sidekiq -c 5 -v
```

### 4. Configurar el Frontend

```bash
cd frontend

# Instalar dependencias
npm install

# Iniciar el servidor de desarrollo
npm start
```

La aplicación estará disponible en `http://localhost:3000`

## API Endpoints

### Usuarios
- `POST /api/v1/users` - Crear usuario
- `GET /api/v1/users/:id` - Obtener usuario
- `PATCH /api/v1/users/:id` - Actualizar usuario

### Categorías
- `GET /api/v1/categories` - Listar categorías
- `GET /api/v1/categories/:id` - Obtener categoría
- `POST /api/v1/categories` - Crear categoría (admin)
- `PATCH /api/v1/categories/:id` - Actualizar categoría (admin)
- `DELETE /api/v1/categories/:id` - Eliminar categoría (admin)

### Productos
- `GET /api/v1/products` - Listar productos
- `GET /api/v1/products/:id` - Obtener producto
- `POST /api/v1/products` - Crear producto (admin)
- `PATCH /api/v1/products/:id` - Actualizar producto (admin)
- `DELETE /api/v1/products/:id` - Eliminar producto (admin)

### Órdenes
- `GET /api/v1/orders` - Listar órdenes
- `GET /api/v1/orders/:id` - Obtener orden
- `POST /api/v1/orders` - Crear orden
- `PATCH /api/v1/orders/:id/update_status` - Actualizar estado

## Flujo de Compra con Kafka

1. **Cliente crea orden** → POST `/api/v1/orders`
2. **Backend procesa orden** → Valida stock y crea registros
3. **Evento enviado a Kafka** → Topic `orders`
4. **Sidekiq consume evento** → Procesa la orden asincronamente
5. **Pago simulado** → Espera 2 segundos
6. **Orden completada** → Actualiza estado a `completed`
7. **Notificación enviada** → Kafka topic `order_notifications`
8. **Cliente ve actualización** → Estado sincronizado

## Temas de Kafka Utilizados

- `products`: Eventos de productos (crear, actualizar, eliminar)
- `orders`: Eventos de órdenes (crear, actualizar estado)
- `order_notifications`: Notificaciones de órdenes completadas

## Variables de Entorno

### Backend (`.env`)
```
RAILS_ENV=development
DATABASE_URL=postgresql://postgres:password@localhost:5432/petshop_development
REDIS_URL=redis://localhost:6379/1
KAFKA_BROKER=localhost:9092
```

### Frontend (`.env`)
```
REACT_APP_API_URL=http://localhost:3000/api/v1
```

## Tecnologías Utilizadas

### Backend
- **Rails 7.0** - Framework web
- **PostgreSQL** - Base de datos
- **Kafka** - Sistema de eventos
- **Sidekiq** - Cola de trabajos
- **Redis** - Cache y cola
- **Active Model Serializers** - Serialización JSON

### Frontend
- **React 18** - Librería UI
- **React Router** - Navegación
- **Zustand** - Gestión de estado
- **Tailwind CSS** - Estilos
- **Axios** - Cliente HTTP

### DevOps
- **Docker** - Contenedorización
- **Docker Compose** - Orquestación

## Desarrollo

### Agregar nueva funcionalidad

1. **Backend**: Crear modelo, migración, controller y serializer
2. **Kafka**: Agregar evento en el controller
3. **Jobs**: Crear job en Sidekiq para procesar el evento
4. **Frontend**: Crear componente y página si es necesario
5. **API**: Agregar el servicio de API en el frontend

### Ejecutar tests

```bash
cd backend
rails test

cd frontend
npm test
```

## Troubleshooting

### PostgreSQL no conecta
- Verificar que Docker está corriendo
- Revisar credenciales en `docker-compose.yml`

### Kafka no funciona
- Ejecutar `docker-compose logs kafka`
- Verificar que Zookeeper está funcionando

### Frontend no conecta con API
- Verificar que Rails está corriendo en puerto 3000
- Revisar `.env` en frontend
- Verificar CORS en `config/application.rb`

## Licencia

MIT

## Autor

PetShop - 2024
