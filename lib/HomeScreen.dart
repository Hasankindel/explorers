import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorersdials1/Categories Screens/CategoriesScreen.dart';
import 'package:explorersdials1/Categories%20Screens/Categories%20List.dart';
import 'package:flutter/material.dart';
import 'Banner List/Banners.dart';
import 'Cart Screen/ShoppingCart.dart';
import 'Custom_Drawer/custom_drawer.dart';
import 'Product Description/Product Description.dart';
import 'SearchBar/searchbar.dart';
import 'Trending Product Information/Product Model.dart';
import 'Trending Products/Products Screen.dart';

class myHome extends StatefulWidget {
  const myHome({super.key});

  @override
  State<myHome> createState() => _myHomeState();
}

class _myHomeState extends State<myHome> {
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
        return Product.fromFirestore(doc.data(), doc.id);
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Column(
          children: [
            Row(
              children: [
                Image.asset("assets/images/exp.png",width: 80,height: 80,),
                SizedBox(width: 170,),
                IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
                }, icon: Icon(Icons.shopping_cart_outlined),),

              ],
              crossAxisAlignment: CrossAxisAlignment.center,
            ),
          ],
        ),),
      drawer: CustomDrawer(),
      body:
      SingleChildScrollView(
        child: Container(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FirebaseSearchPage()),
                    );
                  },
                  child: SearchBar(
                    hintText: 'Search...',
                    enabled: false, // prevents keyboard from opening
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories",style:TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                    TextButton(onPressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>Categoriesscreen()) );
                    },
                      child:Text("view all",style:TextStyle(fontWeight:FontWeight.bold,fontSize: 15),),
                    )
        
        
                  ],),
              ),
        
        
        
              // List of categories in circular
        
        
              SizedBox(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SizedBox(
                    height: 100,
                    child: GridView.builder(
                      itemCount: 4,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, // 4 per row
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1, // Make it square
                      ),
                      physics: NeverScrollableScrollPhysics(), // disable scroll so it works inside SingleChildScrollView
                      itemBuilder: (context, index) {
                        final _ = CategoriesSwitch[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => CategoriesSwitch[index]["screen"]),
                            );
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage(CategoriesSwitch[index]['image']),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(height: 6),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
        

              //Banner row

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 15),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.9,  // 90% width
                      height: MediaQuery.of(context).size.height * 0.2, // 20% height
                      child: AutoCarousel(),
                      ),
        
                    ),

                ],
        
              ),
        
              //Trending products row

              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Trending Products",style:TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                    TextButton(onPressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>Trending_Products()) );
                    },
                      child:Text("view all",style:TextStyle(fontWeight:FontWeight.bold,fontSize: 15),),
                    )
                  ],
        
                ),
              ),
        
              //  Trending Products LIst
              SizedBox(
                height: 300,
                child: Padding(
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
              ),
        
            ],
          ),
        ),
      ),



    );
  }
}



