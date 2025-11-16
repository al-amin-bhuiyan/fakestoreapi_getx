import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product.dart';

class SingleProductPage extends StatelessWidget {
  final int productId;
  final ProductController controller = Get.find<ProductController>();

  SingleProductPage({Key? key, required this.productId}) : super(key: key) {
    controller.fetchSingleProduct(productId); // fetch product immediately
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchSingleProduct(productId);
    });
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        } else if (controller.singleProduct.value == null) {
          return Center(child: Text('Product not found'));
        } else {
          final Product product = controller.singleProduct.value!;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                Center(
                  child: Image.network(
                    product.image,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 16),

                // Product Title
                Text(
                  product.title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),

                // Product Category
                Text(
                  'Category: ${product.category}',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                SizedBox(height: 8),

                // Product Price
                Text(
                  '\$${product.price}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                ),
                SizedBox(height: 16),

                // Product Description
                Text(
                  product.description,
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          );
        }
      }),
    );
  }
}
