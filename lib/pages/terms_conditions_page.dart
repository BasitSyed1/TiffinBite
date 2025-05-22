import 'package:flutter/material.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: screenWidth > 600 ? 700 : double.infinity),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome to Tiffin Bite!",
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Please read the following Terms and Conditions carefully before using our food delivery service.",
                ),
                const SizedBox(height: 20),

                _sectionTitle("1. Acceptance of Terms"),
                _sectionText(
                  "By accessing or using the Tiffin Bite app, you agree to be bound by these terms and our privacy policy.",
                ),

                _sectionTitle("2. Service Description"),
                _sectionText(
                  "Tiffin Bite is a food delivery platform providing daily meals, snacks, and beverages from registered restaurants and kitchens.",
                ),

                _sectionTitle("3. Orders and Payments"),
                _sectionText(
                  "All orders must be paid in full before delivery. Prices are subject to change and may vary based on your location and selected items.",
                ),

                _sectionTitle("4. Cancellations and Refunds"),
                _sectionText(
                  "Orders can be cancelled within 5 minutes of placement. Refunds will be processed within 3-5 business days where applicable.",
                ),

                _sectionTitle("5. User Responsibilities"),
                _sectionText(
                  "You agree to provide accurate delivery details and ensure someone is available to receive the order. Misuse of the app may result in suspension.",
                ),

                _sectionTitle("6. Modifications"),
                _sectionText(
                  "Tiffin Bite reserves the right to update or change these terms at any time. Continued use of the service implies acceptance of the updated terms.",
                ),

                const SizedBox(height: 30),
                Center(
                  child: Text(
                    "Thank you for choosing Tiffin Bite!",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper widgets
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepOrange,
        ),
      ),
    );
  }

  Widget _sectionText(String content) {
    return Text(
      content,
      style: const TextStyle(fontSize: 16, height: 1.5),
    );
  }
}
