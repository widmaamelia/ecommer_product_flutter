import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class ProductService {
  static String baseUrl = kIsWeb
      ? "http://localhost:3000"
      : "http://10.0.2.2:3000";

  Future<List<ProductModel>> getProducts() async {
    final response = await http.get(Uri.parse("$baseUrl/products")).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((p) => ProductModel.fromJson(p)).toList();
    } else {
      throw Exception("Gagal memuat data produk. Status code: ${response.statusCode}");
    }
  }
}
