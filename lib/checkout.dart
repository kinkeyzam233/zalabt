import 'package:flutter/material.dart';
import 'model/order_model.dart';
import '../order_store.dart';
import 'order_page.dart';

class CheckoutPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;

  const CheckoutPage({super.key, required this.cartItems});

  double get totalAmount {
    double total = 0;
    for (var item in cartItems) {
      double price =
          double.tryParse(item["price"].replaceAll("Nu. ", "")) ?? 0;
      int qty = item["quantity"];
      total += price * qty;
    }
    return total;
  }

  void _placeOrder(BuildContext context) {
    if (cartItems.isEmpty) return;

    final order = OrderModel(
      orderId: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List.from(cartItems),
      amount: totalAmount + 50, // includes delivery
      status: "Pending",
      createdAt: DateTime.now(),
    );

    // ✅ Save order
    OrderStore.orders.add(order);

    // ✅ Feedback
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Order placed successfully!")),
    );

    // ✅ Navigate to Orders Page
    Future.delayed(const Duration(milliseconds: 600), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const OrdersPage()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: const Color(0xFF4C7D95),
      ),
      body: cartItems.isEmpty
          ? const Center(child: Text("No items to checkout"))
          : Column(
              children: [
                // 📍 Address
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Delivery Address: kinley",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🛒 Cart Items
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    itemCount: cartItems.length,
                    itemBuilder: (_, index) {
                      final item = cartItems[index];
                      int qty = item["quantity"];
                      double price = double.tryParse(
                              item["price"].replaceAll("Nu. ", "")) ??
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
                                child: Image.asset(item["image"],
                                    fit: BoxFit.contain),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item["name"],
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Nu. ${price.toStringAsFixed(2)} x $qty",
                                      style: const TextStyle(
                                          color: Colors.grey),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Nu. ${(price * qty).toStringAsFixed(2)}",
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 💰 Summary & Checkout
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      summaryRow("Total Amount", totalAmount),
                      summaryRow("Delivery Charges", 50),
                      const Divider(),
                      summaryRow("Grand Total", totalAmount + 50,
                          isBold: true),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => _placeOrder(context),
                          child: const Text(
                            "Confirm Order",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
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

  Widget summaryRow(String title, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontWeight:
                      isBold ? FontWeight.bold : FontWeight.normal)),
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
