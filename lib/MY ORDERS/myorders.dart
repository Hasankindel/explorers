import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// 🔥 Status color helper
Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return Colors.orange;
    case 'processing':
      return Colors.blue;
    case 'delivered':
      return Colors.grey;
    case 'received':
      return Colors.green;
    case 'cancelled':
      return Colors.redAccent;
    default:
      return Colors.black;
  }
}

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Orders"),
        backgroundColor: Colors.red,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: user?.uid)
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final orders = snapshot.data!.docs;

          if (orders.isEmpty) {
            return Center(child: Text("🧾 No orders found"));
          }

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final items = List<Map<String, dynamic>>.from(order['items']);
              final status = order['status'].toString().toLowerCase();

              return Card(
                margin: EdgeInsets.all(10),
                child: ExpansionTile(
                  leading: Icon(Icons.receipt_long, color: Colors.red),
                  title: Text("Rs. ${order['totalAmount']} - ${order['paymentMethod']}"),
                  subtitle: Row(
                    children: [
                      Text("Status: "),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: getStatusColor(status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          order['status'],
                          style: TextStyle(
                            color: getStatusColor(status),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  children: [
                    ...items.map((item) {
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
                            "Qty: ${item['quantity'] ?? 1} • Rs.${item['price'] ?? 0}"),
                      );
                    }).toList(),

                    // ✅ Cancel Button (Only if status is Pending or Processing)
                    if (status == 'pending')
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: Text("Cancel Order"),
                                content: Text("Are you sure you want to cancel this order?"),
                                actions: [
                                  TextButton(
                                    child: Text("No"),
                                    onPressed: () => Navigator.pop(ctx, false),
                                  ),
                                  TextButton(
                                    child: Text("Yes"),
                                    onPressed: () => Navigator.pop(ctx, true),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              await FirebaseFirestore.instance
                                  .collection('orders')
                                  .doc(order.id)
                                  .update({'status': 'Cancelled'});

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Order cancelled")),
                              );
                            }
                          },
                          icon: Icon(Icons.cancel),
                          label: Text("Cancel Order"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
