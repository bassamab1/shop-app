

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:myproject/models/category_model.dart';

class CategoryController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  RxList<CategoryModel> categories = <CategoryModel>[].obs;

  @override
  void onInit(){
    super.onInit();
    _fetchCategories();
  }

  void _fetchCategories(){

    _firestore.collection('categories').snapshots().listen((QuerySnapshot querySnapshot){
      categories.assignAll(querySnapshot.docs.map((doc){
        final data = doc.data() as Map<String, dynamic>;
        return CategoryModel(
        categoryName: data['categoryName'],
        categoryImage: data['categoryImage']
        );
      }).toList(),);
    });
  }
}
