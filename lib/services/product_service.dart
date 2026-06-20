import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static Future<List<Product>> getProducts() async {
    final res = await http.get(Uri.parse('https://fakestoreapi.com/products'));

    if (res.statusCode != 200) {
      throw Exception("Ürünler yüklenemedi");
    }

    final List data = jsonDecode(res.body);

    return data
        .map(
          (e) => Product(
            id: e['id'],
            title: e['title'],
            description: e['description'],
            price: (e['price'] as num).toDouble(),
            image: e['image'],
          ),
        )
        .toList();
  }
}
