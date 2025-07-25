import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Product Description/Product Description.dart';
import '../Trending Product Information/Product Model.dart';

class DigitalScreen extends StatefulWidget {
  const DigitalScreen({super.key});

  @override
  State<DigitalScreen> createState() => _DigitalScreenState();
}

class _DigitalScreenState extends State<DigitalScreen> {
  List<Product> digitalProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDigitalProducts();
  }

  Future<void> fetchDigitalProducts() async {
    try {
      final snapshot =
      await FirebaseFirestore.instance.collection('digitalproducts').get();

      final products = snapshot.docs.map((doc) {
        final data = doc.data();
        return Product.fromFirestore(data, doc.id);
      }).toList();

      setState(() {
        digitalProducts = products;
        isLoading = false;
      });
    } catch (e) {
      print("❌ Error fetching digital products: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Digital Watches")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : digitalProducts.isEmpty
          ? Center(child: Text("No digital watches found."))
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: digitalProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = digitalProducts[index];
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
                        BoxShadow(
                            color: Colors.black12, blurRadius: 4),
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
