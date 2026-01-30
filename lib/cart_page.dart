import 'package:flutter/material.dart';
import 'checkout.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late List<Map<String, dynamic>> items;

  @override
  void initState() {
    super.initState();
    items = widget.cartItems;
  }

  void _increaseQty(int index) {
    setState(() {
      items[index]["quantity"]++;
    });
  }

  void _decreaseQty(int index) {
    setState(() {
      if (items[index]["quantity"] > 1) {
        items[index]["quantity"]--;
      }
    });
  }

  void _removeItem(int index) {
    setState(() => items.removeAt(index));
  }

  void _clearCart() {
    setState(() => items.clear());
  }

  double get totalAmount {
    double total = 0;
    for (var item in items) {
      double price = double.tryParse(
            item["price"]
                .toString()
                .replaceAll("Nu. ", "")
                .replaceAll(",", ""),
          ) ??
          0;
      total += price * item["quantity"];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4C7D95),
        title: Text("Shopping Cart (${items.length})"),
        actions: [
          TextButton(
            onPressed: _clearCart,
            child:
                const Text("Clear All", style: TextStyle(color: Colors.orange)),
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      final item = items[index];
                      int qty = item["quantity"];
                      double price = double.tryParse(
                            item["price"]
                                .toString()
                                .replaceAll("Nu. ", "")
                                .replaceAll(",", ""),
                          ) ??
                          0;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 80,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.asset(
                                  item["image"],
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item["name"],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () =>
                                              _decreaseQty(index),
                                          icon: const Icon(Icons.remove),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            border:
                                                Border.all(color: Colors.grey),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(qty.toString()),
                                        ),
                                        IconButton(
                                          onPressed: () =>
                                              _increaseQty(index),
                                          icon: const Icon(Icons.add),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "Nu. ${price.toStringAsFixed(2)} x $qty",
                                      style: const TextStyle(
                                          color: Colors.grey),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Nu. ${(price * qty).toStringAsFixed(2)}",
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => _removeItem(index),
                                icon: const Icon(Icons.close, color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      _summaryRow("Total Amount", totalAmount, isBold: true),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    CheckoutPage(cartItems: List.from(items)),
                              ),
                            );
                          },
                          child: const Text(
                            "Proceed to Check Out",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _summaryRow(String title, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style:
                TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          ),
          Text(
            amount == 0 ? "FREE" : "Nu.${amount.toStringAsFixed(1)}",
            style: TextStyle(
              fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
