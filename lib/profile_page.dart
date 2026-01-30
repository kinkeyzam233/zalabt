import 'package:flutter/material.dart';
import '../model/app_user.dart';
import 'login.dart';
import 'about_us_page.dart';
import 'feedback_page.dart';
import 'order_page.dart';
import 'model/order_model.dart';
import 'order_tracking_page.dart';
import 'order_store.dart';

class ProfilePage extends StatelessWidget {
  final AppUser user;

  const ProfilePage({super.key, required this.user});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// Profile Image
            CircleAvatar(
              radius: 45,
              backgroundImage: user.imageUrl != null
                  ? NetworkImage(user.imageUrl!)
                  : null,
              child: user.imageUrl == null
                  ? const Icon(Icons.person, size: 50)
                  : null,
            ),
            const SizedBox(height: 12),

            /// Name
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),

            /// Email
            Text(
              user.email,
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),

            _profileTile(Icons.home, "Home", () {
              Navigator.pop(context);
            }),

            _profileTile(Icons.branding_watermark, "Brands", () {}),

            _profileTile(Icons.shopping_cart, "Shopping Cart", () {}),

            /// ✅ Feedback Navigation
            _profileTile(Icons.feedback, "Feedback", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FeedbackPage()),
              );
            }),

            /// ✅ Orders Navigation (Order Tracking -> OrderTrackingPage)
            _profileTile(Icons.track_changes, "Order Tracking", () {
              if (OrderStore.orders.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        OrderTrackingPage(order: OrderStore.orders[0]),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("No orders to track")),
                );
              }
            }),

            /// ✅ About Us Navigation
            _profileTile(Icons.info, "About Us", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUsPage()),
              );
            }),

            _profileTile(Icons.list_alt, "My Orders", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrdersPage()),
              );
            }),
            _profileTile(Icons.person, "My Account", () {}),

            _profileTile(Icons.phone, "Contact Us", () {}),

            const SizedBox(height: 20),

            /// Logout Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  iconColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 22, 79, 101),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool boldBlack = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color.fromARGB(255, 23, 71, 95)),
      title: Text(
        title,
        style: boldBlack
            ? const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              )
            : null,
      ),
      onTap: onTap,
    );
  }
}
