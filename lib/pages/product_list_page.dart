import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/pages/add_product_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../services/api_service.dart';
import '../models/product.dart';
import 'SingleProductPage.dart';
import 'category_products_page.dart';
 // Import your detail page

class ProductListPage extends StatelessWidget {
  final ProductController controller = Get.put(
    ProductController(apiService: ApiService()),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Products'),
        actions: [
          IconButton(
            icon: Icon(Icons.category),
            tooltip: 'Show by Category',
            onPressed: () {
              Get.to(() => CategoryProductsPage());
            },
          ),
          IconButton(
            icon: Icon(Icons.add),
            tooltip: 'Add Product',
            onPressed: () {
              Get.to(AddProductPages());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        } else if (controller.products.isEmpty) {
          return Center(child: Text('No products found'));
        } else {
          final crossAxisCount =
              MediaQuery.of(context).size.width > 600 ? 3 : 2;

          return GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final Product product = controller.products[index];

              return GestureDetector(
                onTap: () {
                  // Navigate to single product page and pass the ID
                  Get.to(() => SingleProductPage(productId:product.id!));
                },
                child: Card(
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Image.network(
                          product.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          product.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text('\$${product.price.toString()}'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
