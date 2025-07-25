import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Product Description/Product Description.dart';
import '../Trending Product Information/Product Model.dart'; // Adjust this import if needed
class AnalogScreen extends StatefulWidget {
  const AnalogScreen({super.key});

  @override
  State<AnalogScreen> createState() => _AnalogScreenState();
}

class _AnalogScreenState extends State<AnalogScreen> {
  List<Product> analogProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAnalogProducts();
  }

  Future<void> fetchAnalogProducts() async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('analogProducts').get();

      if (snapshot.docs.isEmpty) {
        print("No documents found in 'analogProducts' collection.");
      }

      final products = snapshot.docs.map((doc) {
        print("Document fetched: ${doc.data()}"); // <-- DEBUG PRINT
        return Product.fromFirestore(doc.data(), doc.id);
      }).toList();

      setState(() {
        analogProducts = products;
        isLoading = false;
        print("Loaded: ${analogProducts.length} products"); // << here
      });
    } catch (e) {
      print("Error fetching analog products: $e");
      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Analog Watches")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: analogProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = analogProducts[index];
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDescriptionPage(
                          id: product.id,
                          title: product.title,
                          imageUrl: product.imageUrl,
                          description: product.description,
                          price: product.price,
                          stock: product.stock,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(product.imageUrl[0]),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.only(top: 4),
                  width: double.infinity,
                  height: 30,
                  child: Text(
                    product.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
