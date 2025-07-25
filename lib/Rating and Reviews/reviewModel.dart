import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  final String userId;
  final String userName;
  final String comment;
  final double rating;
  final Timestamp timestamp;

  Review({
    required this.userId,
    required this.userName,
    required this.comment,
    required this.rating,
    required this.timestamp,
  });

  // ✅ Convert Firestore document to Review model (null-safe)
  static Review fromMap(Map<String, dynamic> map) {
    return Review(
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? 'Guest',
      comment: map['comment'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      timestamp: map['timestamp'] ?? Timestamp.now(),
    );
  }

  // ✅ Convert Review model to Map for saving to Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'comment': comment,
      'rating': rating,
      'timestamp': timestamp,
    };
  }
}
