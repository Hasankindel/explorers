import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Product Description/Product Description.dart';
import '../Trending Product Information/Product Model.dart';

class Trending_Products extends StatefulWidget {
  const Trending_Products({super.key});

  @override
  State<Trending_Products> createState() => _Trending_ProductsState();
}

class _Trending_ProductsState extends State<Trending_Products> {
  List<Product> trendingProducts = [];
  bool isTrendingLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTrendingProducts();
  }

  Future<void> fetchTrendingProducts() async {
    try {
      final snapshot =
      await FirebaseFirestore.instance.collection('TrendingProducts').get();

      final products = snapshot.docs.map((doc) {
        return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();

      setState(() {
        trendingProducts = products;
        isTrendingLoading = false;
      });
    } catch (e) {
      print("❌ Error fetching trending products: $e");
      setState(() {
        isTrendingLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trending Watches")),
      body: isTrendingLoading
          ? Center(child: CircularProgressIndicator())
          : trendingProducts.isEmpty
          ? Center(child: Text("No Trending watches found."))
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: trendingProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = trendingProducts[index];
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
                        )
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(product.imageUrl.isNotEmpty
                            ? product.imageUrl[0]
                            : 'https://via.placeholder.com/150',),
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
