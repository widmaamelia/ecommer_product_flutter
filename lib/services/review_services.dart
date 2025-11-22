import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/review_model.dart';

class ReviewService {
  static String baseUrl = "http://10.0.2.2:8000/api";

  // GET all reviews
  static Future<List<Review>> getReviews() async {
    final response = await http.get(Uri.parse("$baseUrl/reviews"));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Review.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load reviews");
    }
  }

  // GET review by id
  static Future<Review> getReviewById(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/reviews/$id"));

    if (response.statusCode == 200) {
      return Review.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load review");
    }
  }

  // POST add review
  static Future<Review?> addReview(int productId, int rating, String review) async {
    final response = await http.post(
      Uri.parse("$baseUrl/reviews"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "product_id": productId,
        "rating": rating,
        "review": review,
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 201 || response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Review.fromJson(data); // ⬅️ langsung return review asli dari API
    }

    return null;
  }
}
