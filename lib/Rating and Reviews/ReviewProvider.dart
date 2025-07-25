import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorersdials1/Rating and Reviews/reviewModel.dart';

class ReviewProvider with ChangeNotifier {
  final Map<String, List<Review>> _productReviews = {};

  // ✅ Get locally cached reviews
  List<Review> getReviews(String productId) {
    return _productReviews[productId] ?? [];
  }

  // ✅ Fetch reviews from central "reviews" collection
  Future<void> fetchReviews(String productId) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('reviews') // 👈 centralized reviews collection
          .where('productId', isEqualTo: productId)
          .orderBy('timestamp', descending: true)
          .get();

      final reviews = snapshot.docs
          .map((doc) => Review.fromMap(doc.data()))
          .toList();

      _productReviews[productId] = reviews;
      notifyListeners();
    } catch (e) {
      print("❌ Error fetching reviews for $productId: $e");
    }
  }

  // ✅ Add review to Firestore + update local list
  Future<void> addReview(String productId, Review review) async {
    try {
      final reviewData = review.toMap();
      reviewData['productId'] = productId; // 👈 include product reference

      await FirebaseFirestore.instance
          .collection('reviews')
          .add(reviewData);

      if (!_productReviews.containsKey(productId)) {
        _productReviews[productId] = [];
      }
      _productReviews[productId]!.add(review);
      notifyListeners();
    } catch (e) {
      print("❌ Error adding review for $productId: $e");
    }
  }

  // ✅ Calculate average rating
  double getAverageRating(String productId) {
    final reviews = getReviews(productId);
    if (reviews.isEmpty) return 0.0;

    final total = reviews.fold(0.0, (sum, review) => sum + review.rating);
    return total / reviews.length;
  }
}
