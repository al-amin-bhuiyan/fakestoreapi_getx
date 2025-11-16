import 'dart:convert';

import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/config/apiconfig.dart';
import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/models/product.dart';
import 'package:http/http.dart' as http;

class ApiService {
  //fetch all product
  Future<List<Product>> fetchAllProduct() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseurl}/products'));
    if (response.statusCode == 200) {
      print("yes");
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((toElement) => Product.formJson(toElement)).toList();
    } else {
      throw Exception("this is a error)");
    }
  }

  //fetch all catagory
  Future<List<String>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseurl}/products/categories'),
    );

    if (response.statusCode == 200) {
      print("Success!");
      print(
        response.body,
      ); // ["electronics","jewelery","men's clothing","women's clothing"]

      final List<dynamic> jsonData = jsonDecode(response.body);

      // Map each element to a string
      return jsonData.map((toElement) => toElement.toString()).toList();
    } else {
      throw Exception("Error fetching categories");
    }
  }

  //fecthc product my catagories
  Future<List<Product>> fetchProductsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseurl}/products/category/$category'),
    );
    if (response.statusCode == 200) {
      print("yesdsfsdfsdfsd");
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((toElement) => Product.formJson(toElement)).toList();
    } else {
      throw Exception("this is a error)");
    }
  }

  // create a product
Future<Product?> createPost(Product product) async{
    final response =await http.post(Uri.parse('${ApiConfig.baseurl}/products'),
      headers: {'Content-Type' : 'application/json'},body: jsonEncode(product
          .toJson()),
    );
    if(response.statusCode==200 || response.statusCode==201){
      var data=Product.formJson(jsonDecode(response.body));
     return data;
    }
    else
      {
        throw Exception('Failed to post product');
      }

}
//single post

  Future<Product> fetchSingleProduct(int id) async {
    final response = await http.get(Uri.parse('${ApiConfig.baseurl}/products/$id'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Product.formJson(data); // Assuming Product has a fromJson/formJson method
    } else {
      throw Exception('Failed to fetch product with id $id');
    }
  }


}
