import 'package:flutter/material.dart';
import '../model/app_user.dart';
import 'profile_page.dart';
import 'order_page.dart';
import 'wishlist_page.dart';
import 'cart_page.dart';
import 'category_page.dart';

class HomePage extends StatefulWidget {
  final AppUser user;

  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _pageController;
  int _currentPage = 0;
  bool _isSearching = false;
  int _currentIndex = 0;

  final List<Map<String, String>> _allProducts = [
    {"name": "Smart Watch", "category": "Electronics", "price": "Nu. 3,780.00", "image": "assets/watch.jpg"},
    {"name": "Bluetooth Speaker", "category": "Electronics", "price": "Nu. 1,250.00", "image": "assets/speaker.jpg"},
    {"name": "Headphones", "category": "Electronics", "price": "Nu. 2,100.00", "image": "assets/headphones.jpg"},
    {"name": "Sunglasses", "category": "Accessories", "price": "Nu. 800.00", "image": "assets/sunglasses.jpg"},
    {"name": "Shoes", "category": "Footwear", "price": "Nu. 2,500.00", "image": "assets/shoes.jpg"},
    {"name": "Backpack", "category": "Accessories", "price": "Nu. 1,100.00", "image": "assets/backpack.jpg"},
  ];

  final Map<String, List<Map<String, String>>> categorizedProducts = {
    "Trending": [
      {"name": "Rolex watch", "price": "Nu. 4,200", "image": "assets/watch.jpg"},
      {"name": "Headphones", "price": "Nu. 1,800", "image": "assets/headphones.jpg"},
    ],
    "Recommended": [
      {"name": "smart Lamp", "price": "Nu. 2,400", "image": "assets/sunglasses.jpg"},
      {"name": "box storage ", "price": "Nu. 900", "image": "assets/box storage.jpg"},
    ],
    "Viewed by You": [
      {"name": "Sunglasses", "price": "Nu. 800", "image": "assets/sunglasses.jpg"},
    ],
  };

  List<Map<String, String>> _filteredProducts = [];
  final List<Map<String, String>> _cartItems = [];
  final List<Map<String, String>> _wishlistItems = [];

  @override
  void initState() {
    super.initState();
    _filteredProducts = List.from(_allProducts);
    _pageController = PageController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      _currentPage = (_currentPage + 1) % 3;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _searchProducts() async {
    final controller = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Search Products"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Enter product name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              final query = controller.text.toLowerCase();
              setState(() {
                _filteredProducts = _allProducts
                    .where((p) => p["name"]!.toLowerCase().contains(query))
                    .toList();
                _isSearching = true;
              });
              Navigator.pop(context);
            },
            child: const Text("Search"),
          ),
        ],
      ),
    );
  }

  void _clearSearch() {
    setState(() {
      _filteredProducts = List.from(_allProducts);
      _isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E6B8A),

        /// ✅ ONLY CHANGE: CIRCULAR LOGO
        title: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundImage: AssetImage('assets/logo.png'),
              backgroundColor: Colors.white,
            ),
            const SizedBox(width: 8),
            const Text(
              "Zala.bt",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.clear : Icons.search),
            onPressed: _isSearching ? _clearSearch : _searchProducts,
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartPage(cartItems: _cartItems),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfilePage(user: widget.user),
                ),
              );
            },
          ),
        ],
      ),

      body: ListView(
        children: [
          SizedBox(
            height: 180,
            child: PageView(
              controller: _pageController,
              children: const [
                PromoBanner(image: "assets/watch.jpg"),
                PromoBanner(image: "assets/product1.jpg"),
                PromoBanner(image: "assets/product2.jpg"),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...categorizedProducts.entries.map(
            (entry) => categorySection(entry.key, entry.value),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Recommended deals for you",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            itemCount: _filteredProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (_, index) =>
                productCard(_filteredProducts[index]),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CategoryPage()),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WishlistPage(wishlistItems: _wishlistItems),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => OrdersPage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Orders"),
        ],
      ),
    );
  }

  Widget productCard(Map<String, String> product) {
    final bool isFavorited = _wishlistItems.contains(product);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Stack(
                children: [
                  Image.asset(
                    product["image"]!,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (!_cartItems.contains(product)) {
                            _cartItems.add(product);
                          }
                          if (!_wishlistItems.contains(product)) {
                            _wishlistItems.add(product);
                          }
                        });
                      },
                      child: Icon(
                        Icons.favorite,
                        color: isFavorited ? Colors.red : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              product["name"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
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
  }

  Widget categorySection(String title, List<Map<String, String>> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 190,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: items.length,
              itemBuilder: (_, index) {
                final item = items[index];
                return Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            item["image"]!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          item["name"]!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PromoBanner extends StatelessWidget {
  final String image;

  const PromoBanner({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
      ),
    );
  }
}
