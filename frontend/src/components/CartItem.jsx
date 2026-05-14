import React, { useState } from 'react';
import { FaTrash } from 'react-icons/fa';

export const CartItem = ({ item, onUpdateQuantity, onRemove }) => {
  const [quantity, setQuantity] = useState(item.quantity);
  const price = Number(item.product.price);
  const formattedPrice = Number.isFinite(price) ? price.toFixed(2) : item.product.price;
  const total = Number.isFinite(price) ? (price * quantity).toFixed(2) : item.product.price;

  const handleQuantityChange = (e) => {
    const newQuantity = parseInt(e.target.value, 10);
    setQuantity(newQuantity);
    onUpdateQuantity(item.product.id, newQuantity);
  };

  return (
    <div className="flex items-center gap-4 bg-gray-100 p-4 rounded-lg">
      <div className="flex-1">
        <h4 className="font-bold">{item.product.name}</h4>
        <p className="text-gray-600">${formattedPrice}</p>
      </div>

      <select
        value={quantity}
        onChange={handleQuantityChange}
        className="border border-gray-300 rounded px-2 py-1"
      >
        {[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].map(num => (
          <option key={num} value={num}>{num}</option>
        ))}
      </select>

      <span className="font-bold w-20 text-right">
        ${total}
      </span>

      <button
        onClick={() => onRemove(item.product.id)}
        className="text-red-600 hover:text-red-800 transition"
      >
        <FaTrash />
      </button>
    </div>
  );
};
