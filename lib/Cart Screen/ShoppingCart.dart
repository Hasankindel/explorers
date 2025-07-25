import 'package:explorersdials1/PaymentIntegratin/paymentmethod.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ChangeNotifier.dart';
class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart"),
        backgroundColor: Colors.red,
      ),
      body: cart.items.isEmpty
          ? Center(
        child: Text(
          "🛒 Your cart is empty",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, index) {
                final item = cart.items[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item['image'],
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(item['title']),
                  subtitle: Text("Rs. ${item['price'].toStringAsFixed(0)} Quantity *.${item['quantity'].toStringAsFixed(0)}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cart.removeItem(item);
                    },
                  ),
                );
              },
            ),
          ),

          // 🧾 Total Price and Checkout
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total:",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "Rs. ${cart.totalPrice.toStringAsFixed(0)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>PaymentScreen(
                       cartItems: cart.items, // ✅ Send actual cart items
                       totalAmount: cart.totalPrice.toInt(), // ✅ Send actual total
                     )));},
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(130, 50),
                      foregroundColor: Colors.white, backgroundColor: Colors.red, // text color
                      elevation: 5,
                    ),
                    child: Text("Proceed to Checkout"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
