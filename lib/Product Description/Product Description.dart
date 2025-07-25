import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import '../Cart Screen/ChangeNotifier.dart';
import '../PaymentIntegratin/paymentmethod.dart';
import '../Rating and Reviews/ReviewSection.dart';
class ProductDescriptionPage extends StatefulWidget {
  final String id;
  final String title;
  final List<String> imageUrl;
  final String description;
  final double price;
  final int stock;

  const ProductDescriptionPage({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.price,
    required this.stock  ,
  });

  @override
  State<ProductDescriptionPage> createState() => _ProductDescriptionPageState();
}

class _ProductDescriptionPageState extends State<ProductDescriptionPage> {
  int _currentIndex = 0;
  int _quantity = 1;
  late PageController _pageController;

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  void _openImageViewer(BuildContext context, int initialIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text("${widget.title} Image")),
          body: PhotoViewGallery.builder(
            itemCount: widget.imageUrl.length,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: NetworkImage(widget.imageUrl[index]),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 2,
              );
            },
            pageController: PageController(initialPage: initialIndex),
            scrollPhysics: const BouncingScrollPhysics(),
            backgroundDecoration: BoxDecoration(color: Colors.black),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              width: 250,
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.imageUrl.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _openImageViewer(context, index),
                    child: Container(
                      margin: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: NetworkImage(widget.imageUrl[index]),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 🔘 Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.imageUrl.length, (index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  width: _currentIndex == index ? 12 : 8,
                  height: _currentIndex == index ? 12 : 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentIndex == index ? Colors.black : Colors.grey,
                  ),
                );
              }),
            ),

            // 📄 Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(widget.description,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
              child: Row(
                children: [
                  Text('Rs. ${widget.price.toStringAsFixed(0)}',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Quantity: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: () {
                      if (_quantity > 1) {
                        setState(() {
                          _quantity--;
                        });
                      }
                    },
                  ),
                  Text('$_quantity', style: TextStyle(fontSize: 16)),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      setState(() {
                        _quantity++;
                      });
                    },
                  ),
                  Text(
                    widget.stock > 0 ? "In Stock" : "Out of Stock",
                    style: TextStyle(
                      color: widget.stock > 0 ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),

            // 🛒 Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(130, 50),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: widget.stock > 0
                        ? () {
                      Provider.of<CartProvider>(context, listen: false).addItem({
                        'title': widget.title,
                        'image': widget.imageUrl[0],
                        'price': widget.price,
                        'quantity': _quantity,
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${widget.title} Added to Cart  (x$_quantity)"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                        : null, // 🔒 disables the button if out of stock
                    child: Text("Add to Cart"),
                  ),

                  SizedBox(width: 60),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(130, 50),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: widget.stock > 0
                        ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PaymentScreen(
                            cartItems: [
                              {
                                'id': widget.id,
                                'name': widget.title,
                                'image': widget.imageUrl[0],
                                'price': widget.price,
                                'description': widget.description,
                                'quantity': _quantity,
                              }
                            ],
                            totalAmount: (widget.price * _quantity).toInt(),
                          ),
                        ),
                      );
                    }
                        : null, // 🔒 Disabled if stock is 0 or less
                    child: Text("Buy Now"),
                  ),


                ],
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ProductReviewSection(productId: widget.id),
            ),
          ],
        ),
      ),
    );
  }
}
