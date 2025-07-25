import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:explorersdials1/MY ORDERS/OrderSuccess.dart';
import 'package:provider/provider.dart';

import '../Cart Screen/ChangeNotifier.dart';

class PaymentScreen extends StatefulWidget {
  @override
  final List<Map<String, dynamic>> cartItems;
  final int totalAmount;

  PaymentScreen({
    required this.cartItems,
    required this.totalAmount,
  });
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  Future<void> placeCODOrder() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    await FirebaseFirestore.instance.collection('orders').add({
      'userId': user.uid,
      'items': widget.cartItems,
      'totalAmount': widget.totalAmount,
      'paymentMethod': 'COD',
      'status': 'Pending',
      'timestamp': FieldValue.serverTimestamp(),
    });
    Provider.of<CartProvider>(context, listen: false).clearCart();
    // Navigate to success page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrderSuccessPage(
          cartItems: widget.cartItems,
          totalAmount: widget.totalAmount,
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Payment Method')),
      body:  Column(
            children: [
              ListTile(
                leading: Icon(Icons.money),
                title: Text('Cash on Delivery'),
                onTap: ()=>placeCODOrder(),
              ),
              ListTile(
                leading: Image.asset('assets/images/easypaisa.png', height: 24),
                title: Text('EasyPaisa'),
                onTap: () => Text('EasyPaisa') ,
              ),
              ListTile(
                leading: Image.asset('assets/images/jazzcash.jpg', height: 24),
                title: Text('JazzCash'),
                onTap: () => Text('EasyPaisa') ,
              ),
            ],
          )
      );
  }
}
