
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:myproject/controllers/category_controller.dart';
import 'package:myproject/views/screens/authentication_screens/login_screen.dart';
import 'package:myproject/views/screens/authentication_screens/register_screen.dart';
import 'package:myproject/views/screens/main_scrren.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Platform.isAndroid?await Firebase.initializeApp(
    options: FirebaseOptions(apiKey: 'AIzaSyDGjg8BODGOSTuWhg5_pWgUraLpNMlpPvM',
        appId: '1:827818273414:android:08d146a579356f70c3ff07',
        messagingSenderId: '827818273414',
        projectId: 'my-app-project-27743')
  ): await Firebase.initializeApp();


  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle( // Added const for performance
        statusBarColor: Colors.transparent,));

    return GetMaterialApp( debugShowCheckedModeBanner: false,home: MainScreen(),
    initialBinding: BindingsBuilder((){
      Get.put<CategoryController>(CategoryController());
    },),);




  }
}
