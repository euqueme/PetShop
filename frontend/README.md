# PetShop Frontend

Frontend de la tienda de artículos para mascotas construido con React, Zustand y Tailwind CSS.

## Características

- **React 18**: Librería moderna para UI
- **React Router**: Navegación entre páginas
- **Zustand**: Gestión de estado simple y eficiente
- **Tailwind CSS**: Estilos CSS modernos
- **Axios**: Cliente HTTP para comunicación con la API
- **React Icons**: Iconos para la interfaz

## Instalación

### Requisitos
- Node.js 16+
- npm o yarn

### Pasos

```bash
cd frontend
npm install
```

### Variables de Entorno

Crear archivo `.env`:

```
REACT_APP_API_URL=http://localhost:3000/api/v1
```

### Iniciar el servidor

```bash
npm start
```

La aplicación se abrirá en `http://localhost:3000`

## Estructura del Proyecto

```
frontend/
├── public/
│   └── index.html
├── src/
│   ├── components/
│   │   ├── Header.jsx
│   │   ├── Footer.jsx
│   │   ├── ProductCard.jsx
│   │   └── CartItem.jsx
│   ├── pages/
│   │   ├── ProductsPage.jsx
│   │   ├── CartPage.jsx
│   │   ├── LoginPage.jsx
│   │   └── OrdersPage.jsx
│   ├── services/
│   │   └── api.js
│   ├── store/
│   │   └── index.js
│   ├── App.jsx
│   ├── index.js
│   ├── index.css
│   └── tailwind.config.js
├── package.json
└── .env
```

## Funcionalidades

### Exploración de Productos
- Ver todos los productos disponibles
- Filtrar por categoría
- Buscar productos

### Carrito de Compras
- Agregar productos al carrito
- Actualizar cantidad de productos
- Eliminar productos del carrito
- Ver total de compra

### Autenticación
- Registrarse como nuevo usuario
- Iniciar sesión
- Ver perfil de usuario

### Órdenes
- Crear nueva orden
- Ver historial de órdenes
- Ver estado de órdenes

## Comunicación con el Backend

El frontend se comunica con el backend Rails a través de una API REST en `http://localhost:3000/api/v1`. Utiliza Axios para realizar las solicitudes HTTP.

### Flujo de Compra

1. Usuario navega por los productos
2. Agrega productos al carrito
3. Inicia sesión (si no lo ha hecho)
4. Procede al pago
5. Se crea una orden en el backend
6. El backend procesa la orden a través de Kafka
7. El usuario puede ver el estado de su orden
