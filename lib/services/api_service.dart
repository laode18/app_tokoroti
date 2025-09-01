import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const baseUrl = "https://toko-roti-api.vercel.app";
  static const timeoutDuration = Duration(seconds: 15);

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final res = await http
          .post(
            Uri.parse("$baseUrl/api/auth/login"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email, "password": password}),
          )
          .timeout(timeoutDuration);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        return {"status": false, "message": "Server error: ${res.statusCode}"};
      }
    } catch (e) {
      return {"status": false, "message": "Gagal terhubung ke server"};
    }
  }

  // ================= REGISTER =================
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final res = await http
          .post(
            Uri.parse("$baseUrl/api/auth/register"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "name": name,
              "email": email,
              "password": password,
            }),
          )
          .timeout(timeoutDuration);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        return {"status": false, "message": "Server error: ${res.statusCode}"};
      }
    } catch (e) {
      return {"status": false, "message": "Gagal terhubung ke server"};
    }
  }

  // ================= FETCH PRODUCTS =================
  static Future<List<Product>> fetchProducts() async {
    try {
      final res = await http
          .get(Uri.parse("$baseUrl/api/products"))
          .timeout(timeoutDuration);

      final data = jsonDecode(res.body);
      return (data['data'] as List).map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // ================= DELETE PRODUCT =================
  static Future<Map<String, dynamic>> deleteProduct(int id) async {
    try {
      final res = await http
          .delete(Uri.parse("$baseUrl/api/product/delete/$id"))
          .timeout(timeoutDuration);

      return jsonDecode(res.body);
    } catch (e) {
      return {"status": false, "message": "Gagal terhubung ke server"};
    }
  }

  // ================= CREATE PRODUCT =================
  static Future<Map<String, dynamic>> createProduct({
    required String name,
    required double price,
    required int stock,
    String? imageUrl, // cukup link gambar
  }) async {
    try {
      final res = await http
          .post(
            Uri.parse("$baseUrl/api/product/create"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "name": name,
              "price": price,
              "stock": stock,
              "image": imageUrl ?? "",
            }),
          )
          .timeout(timeoutDuration);

      return jsonDecode(res.body);
    } catch (e) {
      return {"status": false, "message": "Gagal terhubung ke server"};
    }
  }

  // ================= UPDATE PRODUCT =================
  static Future<Map<String, dynamic>> updateProduct({
    required int id,
    required String name,
    required double price,
    required int stock,
    String? imageUrl,
  }) async {
    try {
      final res = await http
          .post(
            Uri.parse("$baseUrl/api/product/update"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "id": id,
              "name": name,
              "price": price,
              "stock": stock,
              if (imageUrl != null) "image": imageUrl,
            }),
          )
          .timeout(timeoutDuration);

      return jsonDecode(res.body);
    } catch (e) {
      return {"status": false, "message": "Gagal terhubung ke server"};
    }
  }
}
