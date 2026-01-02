import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/user/user_view.dart';


void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home:UserView(),
    );
  }
}
