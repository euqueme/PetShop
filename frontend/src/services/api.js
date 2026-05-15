import axios from 'axios';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:3000/api/v1';

const apiClient = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json',
  },
});

// Agregar token a las solicitudes si existe
apiClient.interceptors.request.use((config) => {
  const token = localStorage.getItem('authToken');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

export const userService = {
  register: (userData) => apiClient.post('/users', { user: userData }),
  login: (credentials) => apiClient.post('/users/login', { user: credentials }),
  getUser: (userId) => apiClient.get(`/users/${userId}`),
  updateUser: (userId, userData) => apiClient.patch(`/users/${userId}`, { user: userData }),
};

export const categoryService = {
  getAll: () => apiClient.get('/categories'),
  getById: (categoryId) => apiClient.get(`/categories/${categoryId}`),
  create: (categoryData) => apiClient.post('/categories', { category: categoryData }),
  update: (categoryId, categoryData) => apiClient.patch(`/categories/${categoryId}`, { category: categoryData }),
  delete: (categoryId) => apiClient.delete(`/categories/${categoryId}`),
};

export const productService = {
  getAll: () => apiClient.get('/products'),
  getById: (productId) => apiClient.get(`/products/${productId}`),
  create: (productData) => apiClient.post('/products', { product: productData }),
  update: (productId, productData) => apiClient.patch(`/products/${productId}`, { product: productData }),
  delete: (productId) => apiClient.delete(`/products/${productId}`),
};

export const orderService = {
  getAll: () => apiClient.get('/orders'),
  getById: (orderId) => apiClient.get(`/orders/${orderId}`),
  create: (orderData) => apiClient.post('/orders', { order: orderData }),
  updateStatus: (orderId, status) => apiClient.patch(`/orders/${orderId}/update_status`, { status }),
};

export default apiClient;
