import 'package:flutter/material.dart';
import 'home_page.dart';
import 'model/app_user.dart'; // import your AppUser model

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Logo
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: const AssetImage("assets/logo.png"),
                onBackgroundImageError: (_, __) {},
              ),
              const SizedBox(height: 12),
              const Text(
                "zala.bt",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                "shop online",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 40),

              const Text(
                "Your last sign-in method",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),

              // Google Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  icon: Image.asset(
                    "assets/google.png",
                    height: 24,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error, size: 24, color: Colors.red),
                  ),
                  label: const Text("Continue with Google"),
                  onPressed: () {
                    // Pass AppUser instance
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(
                          user: AppUser(
                            name: "Guest",
                            email: "guest@example.com",
                          ),
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Apple Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.apple, size: 24),
                  label: const Text("Continue with Apple"),
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Facebook Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.facebook, size: 24),
                  label: const Text("Continue with Facebook"),
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Email Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.email, size: 24),
                  label: const Text("Continue with email"),
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                "Need help?",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
