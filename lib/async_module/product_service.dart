import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'product_mode.dart';

class ProductService {
  Future<List<ProductModel>> search(String title) async {

    if (title.isEmpty){
      return [];
    }
    var url = Uri.parse("https://api.escuelajs.co/api/v1/products/?title=$title");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      return compute(productModelFromJson, response.body);
    } else {
      throw Exception("Failed to load data");
    }
  }


  Future<List<ProductModel>> readApi() async {
    var url = Uri.parse("https://api.escuelajs.co/api/v1/products");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      return compute(productModelFromJson, response.body);
    } else {
      throw Exception("Failed to load data");
    }
  }
}