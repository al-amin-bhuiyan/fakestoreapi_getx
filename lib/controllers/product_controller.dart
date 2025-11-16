import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/models/product.dart';
import 'package:e_commarce_app_using_fake_store_api_with_firebase_auth/services/api_service.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{
  final ApiService apiService;

  ProductController({required this.apiService});

  var isLoading=false.obs;
  var products=<Product>[].obs;
  var errorMessage=''.obs;

  var categories =<String>[].obs;
  var selectedCategory=''.obs;
  var singleProduct = Rxn<Product>();

  @override
  void onInit() {

    super.onInit();
    fetchAllProducts();
    fetchCategories();
  }
  void fetchAllProducts() async{
    try{
      isLoading.value=true;
      errorMessage.value='';
      final result=await ApiService().fetchAllProduct();
      products.assignAll(result);
    }
    catch(e){
      errorMessage.value=e.toString();
      print(errorMessage);
    }
    finally{
      isLoading.value=false;
    }
  }

  // Fetch products by category
  void fetchProductsByCategory(String category) async{
    try{
      isLoading.value=true;
      errorMessage.value='';
      selectedCategory.value=category;

      if(category=='All'){
        final result=await ApiService().fetchAllProduct();
        products.assignAll(result);

      }
      else{
        final result =await ApiService().fetchProductsByCategory(category);
        products.assignAll(result);

      }

    }
    catch(e){
      errorMessage.value = e.toString();

    }
    finally{
      isLoading.value=false;
    }

  }
  //fetch catagory
  void fetchCategories() async{
    try{
      final result=await ApiService().fetchCategories();
      categories.assignAll(result);
      categories.insert(0, 'All');
      selectedCategory.value='All';

    }
    catch(e){
      throw Exception("the error is ${e}");
    }
  }
  //create post
 Future<void> createPost(Product product)async {
    try{
      isLoading.value=true;
      final newproduct=await ApiService().createPost(product);
      products.add(newproduct!);
      Get.snackbar("Product Added ", "Product Added Successfully",duration:
      Duration(seconds: 1));



    }
    catch(e){
      throw Exception("the error is ${e}");

    }
    finally{
      isLoading.value=false;
    }
 }

 //single product page
  void fetchSingleProduct(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await apiService.fetchSingleProduct(id);
      singleProduct.value = result;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

}