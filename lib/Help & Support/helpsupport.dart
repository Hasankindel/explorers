import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HelpSupportPage extends StatefulWidget {
  @override
  _HelpSupportPageState createState() => _HelpSupportPageState();
}

class _HelpSupportPageState extends State<HelpSupportPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _complaintController = TextEditingController();
  bool _submitting = false;

  final List<Map<String, String>> faqList = [
    {
      'question': 'How do I place an order?',
      'answer': 'Browse products, add to cart, and checkout.'
    },
    {
      'question': 'What payment options are available?',
      'answer': 'We accept JazzCash, EasyPaisa, and Bank Transfer.'
    },
    {
      'question': 'How do I cancel an order?',
      'answer': 'Go to your order and click cancel before shipping.'
    },
  ];

  Future<void> _submitComplaint() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitting = true);

      try {
        final user = FirebaseAuth.instance.currentUser;
        final complaint = {
          'userId': user?.uid ?? 'guest',
          'email': user?.email ?? 'guest',
          'complaint': _complaintController.text.trim(),
          'timestamp': FieldValue.serverTimestamp(),
        };

        await FirebaseFirestore.instance.collection('complaints').add(complaint);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('✅ Complaint submitted successfully!')),
        );

        _complaintController.clear();
      } catch (e) {
        print('❌ Error submitting complaint: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Failed to submit complaint. Try again.')),
        );
      } finally {
        setState(() => _submitting = false);
      }
    }
  }

  void _launchEmail() async {
    final Uri email = Uri(
      scheme: 'mailto',
      path: 'support@yourapp.com',
      query: 'subject=Support Needed&body=Hi, I need help with...',
    );
    if (await canLaunchUrl(email)) {
      await launchUrl(email);
    }
  }

  void _launchWhatsApp() async {
    final Uri whatsapp = Uri.parse("https://wa.me/923120613119?text=Hi%2C%20I%20need%20help%20with%20my%20order");
    if (await canLaunchUrl(whatsapp)) {
      await launchUrl(whatsapp);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Help & Support')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📚 FAQs", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            ...faqList.map((faq) => ExpansionTile(
              title: Text(faq['question']!),
              children: [Padding(padding: EdgeInsets.all(8.0), child: Text(faq['answer']!))],
            )),
            Divider(height: 30),

            Text("📞 Contact Us", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _launchEmail,
              icon: Icon(Icons.email),
              label: Text("Email Support"),
            ),
            ElevatedButton.icon(
              onPressed: _launchWhatsApp,
              icon: Icon(Icons.chat),
              label: Text("WhatsApp Support"),
            ),
            Divider(height: 30),

            Text("📝 Submit a Complaint", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _complaintController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "Write your complaint here...",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter your complaint' : null,
                  ),
                  SizedBox(height: 10),
                  _submitting
                      ? CircularProgressIndicator()
                      : ElevatedButton.icon(
                    onPressed: _submitComplaint,
                    icon: Icon(Icons.send),
                    label: Text("Submit"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
