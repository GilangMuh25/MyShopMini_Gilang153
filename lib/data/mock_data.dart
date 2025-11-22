import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

final List<Category> mockCategories = [
  Category(
      id: 'makanan', 
      name: 'Makanan', 
      iconCodePoint: Icons.fastfood.codePoint),
  Category(
      id: 'minuman',
      name: 'Minuman',
      iconCodePoint: Icons.local_drink.codePoint),
  Category(
      id: 'elektronik',
      name: 'Elektronik',
      iconCodePoint: Icons.devices.codePoint),
  Category(
      id: 'fashion', 
      name: 'Fashion', 
      iconCodePoint: Icons.checkroom.codePoint), 
  Category(
      id: 'toys', 
      name: 'Toys', 
      iconCodePoint: Icons.toys.codePoint),        
];

final List<Product> mockProducts = [
  // 🍜 Makanan
  Product(
    id: 'p1',
    name: 'Bakso',
    price: 12000,
    categoryId: 'makanan',
    iconCodePoint: Icons.ramen_dining.codePoint,
    imagePath: 'assets/images/bakso.jpg',
  ),
  Product(
    id: 'p2',
    name: 'Mie Goreng',
    price: 10000,
    categoryId: 'makanan',
    iconCodePoint: Icons.set_meal.codePoint,
    imagePath: 'assets/images/mie.jpg',
  ),
  Product(
    id: 'p3',
    name: 'Pizza Mini',
    price: 18000,
    categoryId: 'makanan',
    iconCodePoint: Icons.local_pizza.codePoint,
    imagePath: 'assets/images/pizza.jpg',
  ),

  // 🧃 Minuman
  Product(
    id: 'p4',
    name: 'Es Teh',
    price: 5000,
    categoryId: 'minuman',
    iconCodePoint: Icons.icecream.codePoint,
    imagePath: 'assets/images/esteh.jpg',
  ),
  Product(
    id: 'p5',
    name: 'Air Mineral',
    price: 3000,
    categoryId: 'minuman',
    iconCodePoint: Icons.water_drop.codePoint,
    imagePath: 'assets/images/airmineral.jpg',
  ),
  Product(
    id: 'p6',
    name: 'Susu Coklat',
    price: 7000,
    categoryId: 'minuman',
    iconCodePoint: Icons.local_cafe.codePoint,
    imagePath: 'assets/images/susu.jpg',
  ),

  // 💻 Elektronik
  Product(
    id: 'p7',
    name: 'Mouse Wireless',
    price: 85000,
    categoryId: 'elektronik',
    iconCodePoint: Icons.mouse.codePoint,
    imagePath: 'assets/images/mouse.jpg',
  ),
  Product(
    id: 'p8',
    name: 'Keyboard RGB',
    price: 150000,
    categoryId: 'elektronik',
    iconCodePoint: Icons.keyboard.codePoint,
    imagePath: 'assets/images/keyboard.jpg',
  ),
  Product(
    id: 'p9',
    name: 'Monitor LED',
    price: 950000,
    categoryId: 'elektronik',
    iconCodePoint: Icons.monitor.codePoint,
    imagePath: 'assets/images/monitor.jpg',
  ),
  // 👕 Fashion
  Product(
    id: 'p10',
    name: 'Kemeja',
    price: 150000,
    categoryId: 'fashion',
    iconCodePoint: Icons.checkroom.codePoint,
    imagePath: 'assets/images/kemeja.jpg',
  ),
  Product(
    id: 'p11',
    name: 'Celana Jeans',
    price: 120000,
    categoryId: 'fashion',
    iconCodePoint: Icons.checkroom.codePoint,
    imagePath: 'assets/images/jeans.jpg',
  ),
  Product(
    id: 'p12',
    name: 'Jaket Hoodie',
    price: 150000,
    categoryId: 'fashion',
    iconCodePoint: Icons.hiking.codePoint,
    imagePath: 'assets/images/hoodie.jpg',
  ),

// 🧸 Toys
  Product(
    id: 'p13',
    name: 'Mainan Robot',
    price: 75000,
    categoryId: 'toys',
    iconCodePoint: Icons.smart_toy.codePoint,
    imagePath: 'assets/images/robot.jpg',
  ),
  Product(
    id: 'p14',
    name: 'Puzzle Kayu',
    price: 40000,
    categoryId: 'toys',
    iconCodePoint: Icons.extension.codePoint,
    imagePath: 'assets/images/puzzle.jpg',
  ),
  Product(
    id: 'p15',
    name: 'Mobil Remote',
    price: 95000,
    categoryId: 'toys',
    iconCodePoint: Icons.electric_car.codePoint,
    imagePath: 'assets/images/mobil.jpg',
  ),
];
