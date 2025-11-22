// import 'package:flutter/material.dart';
// import '../models/category.dart';
// import '../data/mock_data.dart';
// import '../widgets/product_card.dart';
// import 'product_detail_screen.dart';
// import '../models/product.dart';

// class ProductListScreen extends StatelessWidget {
//   final Category selectedCategory;

//   const ProductListScreen({super.key, required this.selectedCategory});

//   @override
//   Widget build(BuildContext context) {
//     final List<Product> products = mockProducts
//         .where((p) => p.categoryId == selectedCategory.id)
//         .toList();

//     int crossAxisCount = MediaQuery.of(context).size.width > 900 ? 4 : 2;

//     return Scaffold(
//       appBar: AppBar(title: Text(selectedCategory.name)),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Text('Produk ${selectedCategory.name}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 20),
//             Expanded(
//               child: GridView.builder(
//                 itemCount: products.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: crossAxisCount,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 0.85,
//                 ),
//                 itemBuilder: (context, index) {
//                   final product = products[index];
//                   return ProductCard(
//                     product: product,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => ProductDetailScreen(product: product),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../models/category.dart';
import '../data/mock_data.dart';
import '../utils/format_utils.dart';
import '../widgets/product_card.dart';
import '../screens/product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final Category selectedCategory;

  const ProductListScreen({super.key, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    final products =
        mockProducts.where((p) => p.categoryId == selectedCategory.id).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC), // cream
      appBar: AppBar(
        iconTheme:
            const IconThemeData(color: Colors.white), // ✅ ubah warna ikon back
        title: Text(
          selectedCategory.name,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 78, 49, 42), // coklat gelap
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.brown.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        product.imagePath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4E342E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp ${formatCurrency(product.price)}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF8D6E63),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4E342E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(product: product),
                        ),
                      );
                    },
                    child: const Text('Lihat Detail'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
