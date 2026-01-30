import 'package:flutter/material.dart';
import 'cart_page.dart';

class WishlistPage extends StatelessWidget {
  final List<Map<String, String>> wishlistItems;

  const WishlistPage({
    super.key,
    required this.wishlistItems,
  });

  // ✅ Cart uses the structure CartPage expects
  static final List<Map<String, dynamic>> cartItems = [];

  void _addToCartAndNavigate(BuildContext context, Map<String, String> item) {
    // ✅ Avoid duplicates (by name)
    final existingIndex =
        cartItems.indexWhere((e) => e["name"] == item["name"]);

    if (existingIndex == -1) {
      cartItems.add({
        "name": item["name"],
        "price": item["price"],
        "image": item["image"],
        "quantity": 1, // ✅ REQUIRED by CartPage
      });
    } else {
      // Optional: increase quantity if already exists
      cartItems[existingIndex]["quantity"]++;
    }

    // Snackbar feedback
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Added to cart successfully",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xFF1E6B8A),
        duration: Duration(seconds: 1),
      ),
    );

    // Navigate to CartPage
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!context.mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CartPage(cartItems: cartItems),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E6B8A),
      ),
      body: wishlistItems.isEmpty
          ? const Center(child: Text("No items in wishlist"))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: wishlistItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final item = wishlistItems[index];

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundImage: AssetImage(item["image"]!),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["name"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item["category"] ?? "",
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item["price"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E6B8A),
                          ),
                          onPressed: () =>
                              _addToCartAndNavigate(context, item),
                          child: const Text(
                            "Add to cart",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
