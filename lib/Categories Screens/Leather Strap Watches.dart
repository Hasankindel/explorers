import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Product Description/Product Description.dart';
import '../Trending Product Information/Product Model.dart';

class LeatherStapScreen extends StatefulWidget {
  const LeatherStapScreen({super.key});

  @override
  State<LeatherStapScreen> createState() => _LeatherStapScreenState();
}

class _LeatherStapScreenState extends State<LeatherStapScreen> {
  List<Product> leatherProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchLeatherProducts();
  }

  Future<void> fetchLeatherProducts() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('leatherStrapProducts')
          .get();

      final products = snapshot.docs.map((doc) {
        return Product.fromFirestore(doc.data(), doc.id);
      }).toList();

      setState(() {
        leatherProducts = products;
        isLoading = false;
      });
    } catch (e) {
      print("❌ Error fetching leather strap products: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leather Strap Watches")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : leatherProducts.isEmpty
          ? Center(child: Text("No leather strap watches found."))
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: leatherProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = leatherProducts[index];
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
                          stock:product.stock,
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
