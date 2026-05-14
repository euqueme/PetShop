import React from 'react';
import { FaShoppingCart } from 'react-icons/fa';

export const ProductCard = ({ product, onAddToCart }) => {
  const price = Number(product.price);
  const formattedPrice = Number.isFinite(price) ? price.toFixed(2) : product.price;

  return (
    <div className="bg-white rounded-lg shadow-lg overflow-hidden hover:shadow-xl transition transform hover:-translate-y-2">
      <div className="bg-gray-200 h-48 flex items-center justify-center text-4xl">
        🐾
      </div>

      <div className="p-4">
        <h3 className="font-bold text-lg mb-2">{product.name}</h3>
        <p className="text-gray-600 text-sm mb-3 line-clamp-2">{product.description}</p>

        <div className="flex justify-between items-center mb-4">
          <span className="text-2xl font-bold text-blue-600">${formattedPrice}</span>
          <span className={`text-sm ${product.stock > 0 ? 'text-green-600' : 'text-red-600'}`}>
            {product.stock > 0 ? `${product.stock} en stock` : 'Agotado'}
          </span>
        </div>

        <button
          onClick={() => onAddToCart(product)}
          disabled={product.stock === 0}
          className="w-full bg-blue-600 text-white py-2 rounded flex items-center justify-center gap-2 hover:bg-blue-700 transition disabled:bg-gray-400 disabled:cursor-not-allowed"
        >
          <FaShoppingCart /> Agregar al carrito
        </button>
      </div>
    </div>
  );
};
