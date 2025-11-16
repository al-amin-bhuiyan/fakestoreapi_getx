import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/controllers/product_controller.dart';
import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/models/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AddProductPages extends StatelessWidget{

  final ProductController controller=Get.find<ProductController>();

  TextEditingController title =TextEditingController();
  TextEditingController price =TextEditingController();
  TextEditingController description =TextEditingController();
  TextEditingController image =TextEditingController();
  TextEditingController category =TextEditingController();

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text('Add Product'),
       leading: IconButton(
         icon: Icon(Icons.arrow_back),
         onPressed: () {
           Get.back(); // Navigate back
         },
       ),
     ),
     body: Padding(padding: EdgeInsets.all(19),
       child: Column(
         children: [
           TextField(controller: title,decoration:  InputDecoration
             (labelText:'title'),),
           TextField(controller: price,decoration:  InputDecoration
             (labelText:'Price'),),
           TextField(controller: description,decoration:  InputDecoration
             (labelText:'Description'),),
           TextField(controller: image,decoration:  InputDecoration
             (labelText:'Image Url'),),
           TextField(controller: category,decoration:  InputDecoration
             (labelText:'Category'),),


           Obx(()=>
           controller.isLoading.value?CircularProgressIndicator():
              ElevatedButton(onPressed: (){
                final product=Product(title: title.text,
                    price:  double.tryParse(price.text) ?? 0,
                    description: description.text
                    , category: category.text,
                    image: image.text);
                controller.createPost(product);


                 }, child: Text("Submit")),
           )


         ],
       ),
     ),
   );
  }


}