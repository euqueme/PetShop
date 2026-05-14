import React from 'react';

export const Footer = () => {
  return (
    <footer className="bg-gray-800 text-white py-8 mt-12">
      <div className="container mx-auto px-4">
        <div className="grid grid-cols-3 gap-8 mb-8">
          <div>
            <h3 className="font-bold text-lg mb-4">🐾 PetShop</h3>
            <p className="text-gray-400">Tu tienda de confianza para artículos de mascotas</p>
          </div>

          <div>
            <h4 className="font-bold mb-4">Enlaces Útiles</h4>
            <ul className="text-gray-400 space-y-2">
              <li><a href="#" className="hover:text-white">Productos</a></li>
              <li><a href="#" className="hover:text-white">Categorías</a></li>
              <li><a href="#" className="hover:text-white">Contacto</a></li>
            </ul>
          </div>

          <div>
            <h4 className="font-bold mb-4">Contacto</h4>
            <p className="text-gray-400">Email: info@petshop.com</p>
            <p className="text-gray-400">Teléfono: +1 (555) 123-4567</p>
          </div>
        </div>

        <div className="border-t border-gray-700 pt-4 text-center text-gray-400">
          <p>&copy; 2024 PetShop. Todos los derechos reservados.</p>
        </div>
      </div>
    </footer>
  );
};
