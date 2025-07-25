import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Product Description/Product Description.dart';
import '../Trending Product Information/Product Model.dart';

class ChronographScreen extends StatefulWidget {
  const ChronographScreen({super.key});

  @override
  State<ChronographScreen> createState() => _ChronographScreenState();
}

class _ChronographScreenState extends State<ChronographScreen> {
  List<Product> chronographProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchChronographProducts();
  }

  Future<void> fetchChronographProducts() async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('chronographProducts').get();

      final products = snapshot.docs.map((doc) {
        return Product.fromFirestore(doc.data(), doc.id);
      }).toList();

      setState(() {
        chronographProducts = products;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching chronograph products: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chronograph Watches (${chronographProducts.length})")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : chronographProducts.isEmpty
          ? Center(child: Text("No chronograph products found."))
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: chronographProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = chronographProducts[index];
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
