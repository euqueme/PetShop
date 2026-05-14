# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create categories
dog_category = Category.create(
  name: 'Perros',
  description: 'Artículos y alimentos para perros'
)

cat_category = Category.create(
  name: 'Gatos',
  description: 'Artículos y alimentos para gatos'
)

bird_category = Category.create(
  name: 'Pájaros',
  description: 'Artículos y alimentos para pájaros'
)

# Create products for dogs
Product.create([
  {
    name: 'Alimento para Perros Premium',
    description: 'Alimento balanceado de alta calidad para perros adultos',
    price: 35.99,
    stock: 50,
    category_id: dog_category.id
  },
  {
    name: 'Collar Ajustable',
    description: 'Collar seguro y cómodo ajustable para perros',
    price: 12.50,
    stock: 100,
    category_id: dog_category.id
  },
  {
    name: 'Pelota de Juego',
    description: 'Pelota resistente para jugar y ejercitar a tu perro',
    price: 8.99,
    stock: 75,
    category_id: dog_category.id
  },
  {
    name: 'Cama para Perro',
    description: 'Cama cómoda y suave para que tu perro descanse',
    price: 45.00,
    stock: 30,
    category_id: dog_category.id
  }
])

# Create products for cats
Product.create([
  {
    name: 'Alimento para Gatos Gourmet',
    description: 'Alimento especial con sabor a pescado para gatos',
    price: 28.50,
    stock: 60,
    category_id: cat_category.id
  },
  {
    name: 'Arenero de Lujo',
    description: 'Arenero cerrado con filtro de olor',
    price: 65.00,
    stock: 20,
    category_id: cat_category.id
  },
  {
    name: 'Juguete con Catnip',
    description: 'Juguete interactivo relleno de catnip natural',
    price: 5.99,
    stock: 150,
    category_id: cat_category.id
  },
  {
    name: 'Rascador para Gatos',
    description: 'Rascador vertical de sisal para cuidar las uñas',
    price: 39.99,
    stock: 25,
    category_id: cat_category.id
  }
])

# Create products for birds
Product.create([
  {
    name: 'Semillas Mixtas para Pájaros',
    description: 'Mezcla nutritiva de semillas premium para aves',
    price: 15.99,
    stock: 80,
    category_id: bird_category.id
  },
  {
    name: 'Jaula Espaciosa',
    description: 'Jaula grande y aireada para pájaros',
    price: 89.99,
    stock: 15,
    category_id: bird_category.id
  },
  {
    name: 'Perchas para Pájaros',
    description: 'Set de 3 perchas de madera natural',
    price: 12.99,
    stock: 40,
    category_id: bird_category.id
  }
])

# Create sample user
User.create(
  email: 'user@example.com',
  name: 'Usuario Demo',
  password: 'password123',
  password_confirmation: 'password123',
  role: :customer
)

# Create admin user
User.create(
  email: 'admin@example.com',
  name: 'Administrador',
  password: 'admin123',
  password_confirmation: 'admin123',
  role: :admin
)

puts "✅ Database seeded successfully!"
puts "📦 Created #{Product.count} products"
puts "🏷️  Created #{Category.count} categories"
puts "👤 Created #{User.count} users"
