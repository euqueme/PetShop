import React, { useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useCartStore, useAuthStore } from '../store';
import { orderService } from '../services/api';
import { CartItem } from '../components/CartItem';
import { FaArrowLeft } from 'react-icons/fa';

export const CartPage = () => {
  const navigate = useNavigate();
  const { items, removeItem, updateQuantity, getTotal, clearCart } = useCartStore();
  const { user, isAuthenticated } = useAuthStore();
  const total = getTotal();

  const handleCheckout = async () => {
    if (!isAuthenticated) {
      navigate('/login');
      return;
    }

    if (items.length === 0) {
      alert('El carrito está vacío');
      return;
    }

    try {
      const orderData = {
        user_id: user.id,
        order_items_attributes: items.map(item => ({
          product_id: item.product.id,
          quantity: item.quantity,
          price: item.product.price,
        })),
      };

      const response = await orderService.create(orderData);
      alert('Orden creada exitosamente');
      clearCart();
      navigate('/orders');
    } catch (error) {
      console.error('Error creating order:', error);
      const errorMessage = error.response?.data?.error || 
                          error.response?.data?.errors || 
                          error.message || 
                          'Error desconocido';
      alert('Error al crear la orden: ' + JSON.stringify(errorMessage));
    }
  };

  return (
    <div className="container mx-auto py-8 px-4">
      <button
        onClick={() => navigate('/products')}
        className="flex items-center gap-2 text-blue-600 hover:text-blue-800 mb-6"
      >
        <FaArrowLeft /> Volver a productos
      </button>

      <h2 className="text-3xl font-bold mb-6">Carrito de Compras</h2>

      {items.length === 0 ? (
        <div className="text-center py-12 bg-gray-100 rounded-lg">
          <p className="text-gray-600 text-lg mb-4">Tu carrito está vacío</p>
          <button
            onClick={() => navigate('/products')}
            className="bg-blue-600 text-white px-6 py-2 rounded hover:bg-blue-700 transition"
          >
            Continuar comprando
          </button>
        </div>
      ) : (
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <div className="lg:col-span-2 space-y-4">
            {items.map(item => (
              <CartItem
                key={item.product.id}
                item={item}
                onUpdateQuantity={updateQuantity}
                onRemove={removeItem}
              />
            ))}
          </div>

          <div className="bg-white p-6 rounded-lg shadow-lg h-fit sticky top-6">
            <h3 className="text-xl font-bold mb-4">Resumen</h3>

            <div className="space-y-4 mb-6">
              <div className="flex justify-between">
                <span>Subtotal:</span>
                <span>${total.toFixed(2)}</span>
              </div>
              <div className="flex justify-between text-sm text-gray-600">
                <span>Envío:</span>
                <span>Gratis</span>
              </div>
              <div className="border-t pt-4 flex justify-between font-bold text-lg">
                <span>Total:</span>
                <span>${total.toFixed(2)}</span>
              </div>
            </div>

            <button
              onClick={handleCheckout}
              className="w-full bg-green-600 text-white py-3 rounded font-bold hover:bg-green-700 transition"
            >
              Proceder al Pago
            </button>

            {!isAuthenticated && (
              <p className="text-sm text-gray-600 mt-4 text-center">
                Necesitas iniciar sesión para completar la compra
              </p>
            )}
          </div>
        </div>
      )}
    </div>
  );
};
