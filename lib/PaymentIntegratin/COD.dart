import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> placeCODOrder({
  required List<Map<String, dynamic>> cartItems,
  required int totalAmount,
}) async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) return;

  await FirebaseFirestore.instance.collection('orders').add({
    'userId': user.uid,
    'items': cartItems,
    'totalAmount': totalAmount,
    'paymentMethod': 'COD',
    'status': 'Pending',
    'timestamp': FieldValue.serverTimestamp(),
  });
}
