import 'package:flutter/material.dart';

class CategoryProductsPage extends StatelessWidget {
  final String categoryName;

  const CategoryProductsPage({
    super.key,
    required this.categoryName,
  });

  // Dummy products mapped by category
  List<Map<String, String>> get products {
    final allProducts = <Map<String, String>>[
      {
        "name": "Beach Swimsuit",
        "category": "Swimsuits and Coverups",
        "price": "Nu. 2,200",
        "image": "assets/swimmer.jpg",
      },
      {
        "name": "Denim Jacket",
        "category": "Jean everything",
        "price": "Nu. 3,500",
        "image": "assets/jeans.jpg",
      },
      {
        "name": "Hair Wig",
        "category": "Beauty products and hair-wigs",
        "price": "Nu. 1,800",
        "image": "assets/Beauty.jpg",
      },
      {
        "name": "Gym Set",
        "category": "Workout Clothes",
        "price": "Nu. 2,900",
        "image": "assets/workout.jpg",
      },
      {
        "name": "Stylish Hat",
        "category": "Hats on hats!",
        "price": "Nu. 1,200",
        "image": "assets/Hats.jpg",
      },
    ];

    return allProducts
        .where((p) => p["category"] == categoryName)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: products.isEmpty
          ? const Center(child: Text("No products found"))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (_, index) {
                final product = products[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(
                            product["image"]!,
                            fit: BoxFit.contain,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          product["name"]!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          product["price"]!,
                          style: const TextStyle(
                            color: Color(0xFF1E6B8A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
