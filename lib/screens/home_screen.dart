import 'package:flutter/material.dart';
import '../widgets/category_card.dart';
import '../models/category.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'label': 'Makanan', 'image': 'assets/images/makanan.jpg'},
      {'label': 'Minuman', 'image': 'assets/images/minuman.jpg'},
      {'label': 'Elektronik', 'image': 'assets/images/elektronik.jpg'},
      {'label': 'Fashion', 'image': 'assets/images/fashion.jpg'},
      {'label': 'Toys', 'image': 'assets/images/toys.jpg'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC), // cream
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔥 Banner 
              Container(
                height: 120,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/shop.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Visit Our Store',
                            style: TextStyle(
                              color: Color.fromARGB(255, 32, 20, 16),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'BUDGET CORNER',
                            style: TextStyle(
                              color: Color.fromARGB(255, 32, 20, 16),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.brown,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: () {
                              // Navigasi ke kategori pertama (contoh)
                              final selectedCategory = Category(
                                id: 'makanan',
                                name: 'Makanan',
                                iconCodePoint: Icons.fastfood.codePoint,
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProductListScreen(selectedCategory: selectedCategory),
                                ),
                              );
                            },
                            child: const Text('Shop Now'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🛍️ Judul Kategori
              const Text(
                'Pilih Kategori',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E342E), // coklat gelap
                ),
              ),
              const SizedBox(height: 24),

              // 🧃 Grid Kategori
              Expanded(
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return CategoryCard(
                      label: cat['label']!,
                      imagePath: cat['image']!,
                      onTap: () {
                        final selectedCategory = Category(
                          id: cat['label']!.toLowerCase(), // 'makanan', 'minuman', 'elektronik'
                          name: cat['label']!,
                          iconCodePoint: Icons.category.codePoint,
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductListScreen(selectedCategory: selectedCategory),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../widgets/category_card.dart';
// import '../models/category.dart';
// import 'product_list_screen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final categories = [
//       {'label': 'Makanan', 'image': 'assets/images/makanan.jpg'},
//       {'label': 'Minuman', 'image': 'assets/images/minuman.jpg'},
//       {'label': 'Elektronik', 'image': 'assets/images/elektronik.jpg'},
//     ];

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5DC),
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             // 🔥 FULL WIDTH BANNER (Tidak terkena padding)
//             Container(
//               width: double.infinity,
//               height: 150,
//               margin: const EdgeInsets.only(bottom: 24),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//                 image: const DecorationImage(
//                   image: AssetImage('assets/images/shop.jpg'),
//                   fit: BoxFit.cover, // memenuhi box
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.black.withOpacity(0.5),
//                           Colors.transparent
//                         ],
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Visit Our Store',
//                           style: TextStyle(
//                             color: Color(0xFF8D6E63),
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         const Text(
//                           'BUDGET CORNER',
//                           style: TextStyle(
//                             color: Color(0xFF8D6E63),
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const Spacer(),
//                         ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.brown,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 24, vertical: 10),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                           ),
//                           onPressed: () {
//                             final selectedCategory = Category(
//                               id: 'makanan',
//                               name: 'Makanan',
//                               iconCodePoint: Icons.fastfood.codePoint,
//                             );
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => ProductListScreen(
//                                     selectedCategory: selectedCategory),
//                               ),
//                             );
//                           },
//                           child: const Text('Shop Now'),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // 🔽 SEMUA KONTEN DI BAWAHNYA BARU DIBERI PADDING
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Pilih Kategori',
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF4E342E),
//                     ),
//                   ),
//                   const SizedBox(height: 24),
//                 ],
//               ),
//             ),

//             // 🧃 GridView tetap memakai Expanded
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 24),
//                 child: GridView.builder(
//                   itemCount: categories.length,
//                   gridDelegate:
//                       const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     mainAxisSpacing: 20,
//                     crossAxisSpacing: 20,
//                     childAspectRatio: 0.9,
//                   ),
//                   itemBuilder: (context, index) {
//                     final cat = categories[index];
//                     return CategoryCard(
//                       label: cat['label']!,
//                       imagePath: cat['image']!,
//                       onTap: () {
//                         final selectedCategory = Category(
//                           id: cat['label']!.toLowerCase(),
//                           name: cat['label']!,
//                           iconCodePoint: Icons.category.codePoint,
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => ProductListScreen(
//                                 selectedCategory: selectedCategory),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

