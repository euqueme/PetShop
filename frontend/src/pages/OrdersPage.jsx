import React, { useEffect, useState } from 'react';
import { useAuthStore } from '../store';
import { orderService } from '../services/api';

export const OrdersPage = () => {
  const { user, isAuthenticated } = useAuthStore();
  const [orders, setOrders] = useState([]);
  const [isLoading, setIsLoading] = useState(false);

  useEffect(() => {
    if (isAuthenticated) {
      loadOrders();
    }
  }, [isAuthenticated]);

  const loadOrders = async () => {
    setIsLoading(true);
    try {
      const response = await orderService.getAll();
      setOrders(response.data || []);
    } catch (error) {
      console.error('Error loading orders:', error);
    } finally {
      setIsLoading(false);
    }
  };

  const getStatusColor = (status) => {
    const colors = {
      pending: 'bg-yellow-100 text-yellow-800',
      processing: 'bg-blue-100 text-blue-800',
      completed: 'bg-green-100 text-green-800',
      cancelled: 'bg-red-100 text-red-800',
    };
    return colors[status] || colors.pending;
  };

  if (!isAuthenticated) {
    return (
      <div className="container mx-auto py-12 text-center">
        <p className="text-gray-600 text-lg">Por favor inicia sesión para ver tus órdenes</p>
      </div>
    );
  }

  if (isLoading) {
    return <div className="container mx-auto py-8 text-center">Cargando órdenes...</div>;
  }

  return (
    <div className="container mx-auto py-8 px-4">
      <h2 className="text-3xl font-bold mb-6">Mis Órdenes</h2>

      {orders.length === 0 ? (
        <div className="text-center py-12 bg-gray-100 rounded-lg">
          <p className="text-gray-600 text-lg">No tienes órdenes aún</p>
        </div>
      ) : (
        <div className="space-y-4">
          {orders.map(order => (
            <div key={order.id} className="bg-white rounded-lg shadow-lg p-6">
              <div className="flex justify-between items-start mb-4">
                <div>
                  <h3 className="font-bold text-lg">Orden #{order.id}</h3>
                  <p className="text-gray-600">Fecha: {new Date(order.created_at).toLocaleDateString()}</p>
                </div>
                <span className={`px-4 py-2 rounded font-bold ${getStatusColor(order.status)}`}>
                  {order.status}
                </span>
              </div>

              <div className="mb-4">
                <h4 className="font-bold mb-2">Artículos:</h4>
                {order.order_items?.map(item => (
                  <div key={item.id} className="flex justify-between text-sm text-gray-600 ml-4">
                    <span>{item.product?.name} x {item.quantity}</span>
                    <span>${(item.price * item.quantity).toFixed(2)}</span>
                  </div>
                ))}
              </div>

              <div className="border-t pt-4 flex justify-between">
                <span className="font-bold">Total:</span>
                <span className="text-xl font-bold text-blue-600">${order.total_price.toFixed(2)}</span>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};
