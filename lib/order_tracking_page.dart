import 'package:flutter/material.dart';
import '../widgets/common_header_page.dart';
import 'model/order_model.dart';
import 'order_store.dart';
import 'order_page.dart';
import '../model/app_user.dart'; // needed for OrdersPage navigation

class OrderTrackingPage extends StatelessWidget {
  final OrderModel order;
  final AppUser? user; // optional, to pass back to OrdersPage

  const OrderTrackingPage({super.key, required this.order, this.user});

  int _currentStep() {
    switch (order.status) {
      case "Packed":
        return 1;
      case "Out for Delivery":
        return 2;
      case "Delivered":
        return 3;
      default:
        return 0;
    }
  }

  double _progressValue() {
    return (_currentStep() + 1) / 4; // 4 total steps
  }

  @override
  Widget build(BuildContext context) {
    final step = _currentStep();
    final steps = ["Confirmed", "Packed", "Out for Delivery", "Delivered"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Tracking"),
        backgroundColor: const Color(0xFF4A7C95),

        /// ✅ BACK BUTTON: Navigate to OrdersPage
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OrdersPage(user: user),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CommonHeader(title: "Track Your Order"),

            // ---------------- GRAPH ----------------
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Order Progress",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: _progressValue(),
                  minHeight: 8,
                  backgroundColor: Colors.grey[300],
                  valueColor: const AlwaysStoppedAnimation(Colors.green),
                ),
                const SizedBox(height: 20),
              ],
            ),

            // ---------------- Stepper Graph ----------------
            Row(
              children: List.generate(steps.length, (index) {
                bool done = step >= index;
                return Expanded(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            done ? Colors.green : Colors.grey[300],
                        child: done
                            ? const Icon(Icons.check,
                                size: 18, color: Colors.white)
                            : Text(
                                "${index + 1}",
                                style: const TextStyle(color: Colors.black),
                              ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        steps[index],
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                );
              }),
            ),

            Row(
              children: List.generate(steps.length - 1, (index) {
                bool done = step > index;
                return Expanded(
                  child: Container(
                    height: 4,
                    color: done ? Colors.green : Colors.grey[300],
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            TrackingTile(
              title: "Order Confirmed",
              subtitle: "Your order has been placed",
              done: step >= 0,
            ),
            TrackingTile(
              title: "Packed",
              subtitle: "Your order is being packed",
              done: step >= 1,
            ),
            TrackingTile(
              title: "Out for Delivery",
              subtitle: "Courier is on the way",
              done: step >= 2,
            ),
            TrackingTile(
              title: "Delivered",
              subtitle: "Order delivered successfully",
              done: step >= 3,
            ),

            const SizedBox(height: 20),

            if (order.status != "Delivered")
              ElevatedButton(
                onPressed: () {
                  OrderStore.updateOrderStatus(order.orderId, "Delivered");

                  // ✅ Go back to OrdersPage after marking delivered
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrdersPage(user: user),
                    ),
                  );
                },
                child: const Text("Mark as Delivered"),
              ),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------
   Tracking Tile
-------------------------------------------------------- */
class TrackingTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool done;

  const TrackingTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        done ? Icons.check_circle : Icons.radio_button_unchecked,
        color: done ? Colors.green : Colors.grey,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
