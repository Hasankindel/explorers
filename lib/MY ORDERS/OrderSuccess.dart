import 'dart:async';
import 'package:explorersdials1/HomeScreen.dart';
import 'package:flutter/material.dart';

import '../Navigation Screen/NavigationBar.dart';

class OrderSuccessPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final int totalAmount;
  OrderSuccessPage({required this.cartItems, required this.totalAmount});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigationbarScreen()),
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Placed")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Center(
            child: Text(
              "🎉 Order placed successfully!",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text("Items:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];

                return ListTile(
                  leading: item['image'] != null
                      ? CircleAvatar(
                    backgroundImage: NetworkImage(item['image']),
                  )
                      : CircleAvatar(
                    child: Icon(Icons.image_not_supported),
                  ),
                  title: Text(item['name'] ?? item['title'] ?? 'No Name'),
                  subtitle: Text(
                    "Qty: ${item['quantity'] ?? 1} | Rs.${item['price'] ?? 0}",
                  ),
                );
              },
            ),
          ),
          Divider(),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Total: Rs.${widget.totalAmount}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          )
        ],
      ),
    );
  }
}
