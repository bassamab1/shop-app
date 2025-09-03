

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myproject/controllers/category_controller.dart';

class categoryItem extends StatefulWidget {
  const categoryItem({super.key});

  @override
  State<categoryItem> createState() => _categoryItemState();
}

class _categoryItemState extends State<categoryItem> {
  final CategoryController _categoryController =  Get.find<CategoryController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.builder(
            shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
              itemCount: _categoryController.categories.length,
              gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 4,
              crossAxisSpacing: 8,
              crossAxisCount: 4), itemBuilder:(context,index){
              return InkWell(
                onTap: (){
                },child: Column(
                children: [
                  Image.network(_categoryController.categories[index].categoryImage,
                  width: 47,
                  height: 47,
                  fit: BoxFit.cover,),
                  Text(_categoryController.categories[index].categoryName,style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                    fontSize: 14
                  )
                  )])

              );


          })]);




    });
  }
}
