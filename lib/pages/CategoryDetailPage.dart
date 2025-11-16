import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../controllers/product_controller.dart';

class CategoryDetailPage extends StatelessWidget {
  final String category;
  final ProductController controller = Get.find<ProductController>();

  CategoryDetailPage({required this.category});

  @override
  Widget build(BuildContext context) {
    // Fetch products AFTER the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchProductsByCategory(category);
    });

    return Scaffold(
      appBar: AppBar(title: Text(category.toUpperCase())),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        } else if (controller.products.isEmpty) {
          return Center(child: Text('No products found in this category'));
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
              final product = controller.products[index];
              return Card(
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
                      child: Text('\$${product.price}'),
                    ),
                  ],
                ),
              );
            },
          );
        }
      }),
    );
  }
}
