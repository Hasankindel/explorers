import 'package:flutter/material.dart';

class ExplorersPrivacyPolicyPage extends StatelessWidget {
  const ExplorersPrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Privacy Policy"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Explorers Dials - Privacy Policy",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text(
                "At Explorers Dials, your privacy is very important to us. This policy explains how we collect, use, and safeguard your information when you use our app.",
              ),
              SizedBox(height: 20),
              Text("1. What We Collect",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "• Name, email, and phone number (via Google login or manual signup).\n"
                    "• Shipping address and payment method details.\n"
                    "• Reviews, product preferences, and order history.",
              ),
              SizedBox(height: 16),
              Text("2. How We Use Your Data",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "• To process orders and deliver products.\n"
                    "• To provide personalized shopping experience.\n"
                    "• To improve customer support and marketing efforts.",
              ),
              SizedBox(height: 16),
              Text("3. Third-Party Services",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "• We use Firebase for user authentication and database.\n"
                    "• JazzCash & EasyPaisa are used for local payment processing.\n"
                    "• We are not responsible for the privacy practices of third parties.",
              ),
              SizedBox(height: 16),
              Text("4. Security",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "We implement strong encryption and security practices to protect your personal data from unauthorized access.",
              ),
              SizedBox(height: 16),
              Text("5. Your Rights",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "You have the right to request account deletion, review your data, or opt-out of marketing communications.",
              ),
              SizedBox(height: 16),
              Text("6. Changes to This Policy",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "We may update this policy from time to time. Any updates will be reflected here.",
              ),
              SizedBox(height: 16),
              Text("7. Contact Us",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "For questions or complaints regarding your privacy, contact us via WhatsApp at +92 312 0613119 or email: support@explorersdials.com",
              ),
              SizedBox(height: 32),
              Center(
                child: Text("Thank you for trusting Explorers Dials!",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
