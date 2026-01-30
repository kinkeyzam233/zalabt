import 'package:flutter/material.dart';
import '../widgets/common_header_page.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController feedbackController = TextEditingController();

  int? editingIndex;

  final List<Map<String, dynamic>> feedbacks = [
    {
      "name": "@Donga Tenzin Wangchuk",
      "location": "Zhemgang",
      "date": "13-Oct-2024",
      "message": "delayed ??",
      "rating": 2,
    },
    {
      "name": "@Tashi",
      "location": "Thimphu",
      "date": "19-Aug-2024",
      "message": "Nice app",
      "rating": 5,
    },
  ];

  // ---------------- SUBMIT / UPDATE ----------------
  void submitFeedback() {
    if (feedbackController.text.isEmpty) return;

    setState(() {
      if (editingIndex == null) {
        feedbacks.insert(0, {
          "name": "@You",
          "location": "Thimphu",
          "date": _formattedDate(),
          "message": feedbackController.text,
          "rating": 5,
        });
      } else {
        feedbacks[editingIndex!]["message"] = feedbackController.text;
        editingIndex = null;
      }
    });

    feedbackController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Feedback saved ❤️"),
        backgroundColor: Colors.green,
      ),
    );
  }

  String _formattedDate() {
    final now = DateTime.now();
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return "${now.day}-${months[now.month - 1]}-${now.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A7C95),

        /// ✅ LOGO → HOME NAVIGATION (ONLY CHANGE)
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(50),
            onTap: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/logo.png'),
            ),
          ),
        ),

        title: const Text("Feedback"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CommonHeader(title: "We value your feedback"),

            TextField(
              controller: feedbackController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: editingIndex == null
                    ? "Write your feedback here..."
                    : "Edit your feedback...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitFeedback,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.all(14),
                ),
                child: Text(
                  editingIndex == null
                      ? "Submit Feedback"
                      : "Update Feedback",
                ),
              ),
            ),

            const SizedBox(height: 20),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: feedbacks.length,
              itemBuilder: (context, index) {
                return _feedbackCard(feedbacks[index], index);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- FEEDBACK CARD ----------------
  Widget _feedbackCard(Map<String, dynamic> feedback, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF4A7C95),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  feedback["name"],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      setState(() {
                        editingIndex = index;
                        feedbackController.text = feedback["message"];
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      setState(() {
                        feedbacks.removeAt(index);
                      });
                    },
                  ),
                ],
              ),
            ],
          ),

          Text(
            feedback["date"],
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),

          const SizedBox(height: 6),

          Text(
            feedback["location"],
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 10),

          Text(
            '" ${feedback["message"]} "',
            style: const TextStyle(color: Colors.white),
          ),

          const SizedBox(height: 10),

          Row(
            children: List.generate(
              feedback["rating"],
              (index) => const Icon(
                Icons.star,
                color: Colors.yellow,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
