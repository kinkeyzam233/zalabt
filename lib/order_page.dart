import 'package:flutter/material.dart';
import 'model/order_model.dart';
import '../order_store.dart';
import 'home_page.dart';
import '../model/app_user.dart';
import 'order_tracking_page.dart';

class OrdersPage extends StatefulWidget {
  final AppUser? user;

  const OrdersPage({super.key, this.user});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  int _currentIndex = 1; // OrdersPage is index 1

  @override
  Widget build(BuildContext context) {
    final orders = OrderStore.orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),

        /// ✅ BACK BUTTON NAVIGATES TO HOME
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (widget.user != null) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => HomePage(user: widget.user!),
                ),
              );
            } else {
              Navigator.pop(context); // fallback
            }
          },
        ),
      ),

      body: orders.isEmpty
          ? const Center(child: Text("No orders yet"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                return Card(
                  child: ListTile(
                    title: Text(order.orderId),
                    subtitle: Text("Status: ${order.status}"),
                    trailing: Text("₹${order.amount}"),
                    onTap: () {
                      _showOrderSuccess(order);
                    },
                  ),
                );
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == _currentIndex) return;

          setState(() => _currentIndex = index);

          if (index == 0 && widget.user != null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => HomePage(user: widget.user!),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Orders",
          ),
        ],
      ),
    );
  }

  // ---------------- ORDER SUCCESS POPUP ----------------
  void _showOrderSuccess(OrderModel order) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text("Order Successful"),
          ],
        ),
        content: const Text(
          "Your order has been placed successfully.\nYou can track it now.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OrderTrackingPage(
                    order: order,
                  ),
                ),
              );
            },
            child: const Text("Track Order"),
          ),
        ],
      ),
    );
  }
}
