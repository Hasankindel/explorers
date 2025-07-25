import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorersdials1/Rating and Reviews/reviewModel.dart';
import 'AllReviewsPage.dart';
import 'ReviewProvider.dart';

class ProductReviewSection extends StatefulWidget {
  final String productId;

  ProductReviewSection({required this.productId});

  @override
  _ProductReviewSectionState createState() => _ProductReviewSectionState();
}

class _ProductReviewSectionState extends State<ProductReviewSection> {

  double _rating = 0;
  final _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // 🔄 Load reviews from Firebase on widget load
    Provider.of<ReviewProvider>(context, listen: false)
        .fetchReviews(widget.productId);
  }
  Future<String> fetchUserName(String userId) async {
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(userId).get();
      if (doc.exists && doc.data()!.containsKey('name')) {
        return doc['name'];
      } else {
        return "Guest";
      }
    } catch (e) {
      print("❌ Error fetching user name: $e");
      return "Guest";
    }
  }
  @override
  Widget build(BuildContext context) {
    final reviewProvider = Provider.of<ReviewProvider>(context);
    final reviews = reviewProvider.getReviews(widget.productId);
    final avgRating = reviewProvider.getAverageRating(widget.productId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ⭐ Average Rating
        Text("Customer Feedback", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 24),
            SizedBox(width: 6),
            Text("${avgRating.toStringAsFixed(1)} / 5.0", style: TextStyle(fontSize: 16)),
          ],
        ),
        SizedBox(height: 10),

        // ✍️ Write a Review
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Write a Review", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              RatingBar.builder(
                initialRating: 0,
                minRating: 1,
                allowHalfRating: true,
                itemSize: 28,
                itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) => _rating = rating,
              ),
              SizedBox(height: 8),
              SizedBox(
                width: 350,
                height: 80,
                child: TextField(
                  controller: _commentController,
                  decoration: InputDecoration(
                    hintText: "Share your thoughts...",
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        // Fetch user's name from Firestore
                        final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
                        final userName = userDoc.data()?['name'] ?? 'Guest'; // make sure 'name' field exists

                        final review = Review(
                          userId: user.uid,
                          userName: userName,
                          comment: _commentController.text,
                          rating: _rating,
                          timestamp: Timestamp.now(),
                        );
                        await reviewProvider.addReview(widget.productId, review);

                        _commentController.clear();
                        setState(() => _rating = 0);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(130, 50),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.red,
                      elevation: 5,
                    ),
                    child: Text("Submit"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AllReviewsPage(productId: widget.productId),
                        ),
                      );
                    },
                    child: Text("View All Reviews", style: TextStyle(color: Colors.deepOrange)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
