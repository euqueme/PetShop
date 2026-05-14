import React, { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuthStore, useCartStore } from '../store';
import { FaShoppingCart, FaUser, FaSignOutAlt } from 'react-icons/fa';

export const Header = () => {
  const navigate = useNavigate();
  const { user, isAuthenticated, logout } = useAuthStore();
  const { getItemCount } = useCartStore();
  const cartCount = getItemCount();

  const handleLogout = () => {
    logout();
    localStorage.removeItem('authToken');
    navigate('/');
  };

  return (
    <header className="bg-blue-600 text-white py-4 shadow-lg">
      <div className="container mx-auto px-4 flex justify-between items-center">
        <div className="flex items-center gap-2">
          <h1 className="text-2xl font-bold cursor-pointer" onClick={() => navigate('/')}>
            🐾 PetShop
          </h1>
        </div>

        <nav className="flex gap-6 items-center">
          <button
            onClick={() => navigate('/products')}
            className="hover:text-blue-200 transition"
          >
            Productos
          </button>

          <button
            onClick={() => navigate('/cart')}
            className="relative hover:text-blue-200 transition flex items-center gap-2"
          >
            <FaShoppingCart size={20} />
            {cartCount > 0 && (
              <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center">
                {cartCount}
              </span>
            )}
          </button>

          {isAuthenticated ? (
            <>
              <span className="flex items-center gap-2">
                <FaUser />
                {user?.name}
              </span>
              <button
                onClick={handleLogout}
                className="flex items-center gap-2 bg-red-600 px-4 py-2 rounded hover:bg-red-700 transition"
              >
                <FaSignOutAlt /> Salir
              </button>
            </>
          ) : (
            <button
              onClick={() => navigate('/login')}
              className="bg-green-600 px-4 py-2 rounded hover:bg-green-700 transition"
            >
              Iniciar Sesión
            </button>
          )}
        </nav>
      </div>
    </header>
  );
};
