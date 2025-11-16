import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/product_list_page.dart';
import 'controllers/product_controller.dart';
import 'services/api_service.dart';

void main() {
  // Initialize controller
  Get.put(ProductController(apiService: ApiService()));

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      home: ProductListPage(),
    );
  }
}
