import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class DataService {
  // Yönerge Bölüm 5 - Alternatif Test API
  static const String _apiUrl = 'https://fakestoreapi.com/products';

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body) as List<dynamic>;
      return data
          .map((json) => Product.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
          'Ürünler yüklenemedi. HTTP durumu: \${response.statusCode}');
    }
  }
}
