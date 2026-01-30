import 'package:flutter/material.dart';
import '../widgets/common_header_page.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor: const Color(0xFF4A7C95),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            CommonHeader(title: "zala.bt"),

            Text(
              "At Zala.bt, our purpose is simple: To redefine convenience.\n\n"
              "We believe businesses grow with conscience and succeed with soul. "
              "Zala.bt is Bhutan’s pioneering e-commerce platform delivering exactly "
              "what customers want, anytime and anywhere.\n\n"
              "Our platform connects customers with stores across Bhutan, "
              "offering electronics, IT equipment, tools, and more.",
              style: TextStyle(fontSize: 15, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            SizedBox(height: 30),

            Text(
              "Version 2.0.14",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
