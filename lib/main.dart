import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/next_page.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  // This widget is the root of your application.
  var count =0.obs;
  //final count =Rx<int>(0)
   // final count = RxInt(0)
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home:Scaffold(
        appBar: AppBar(
          title: Text('Getx- obx example'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               Obx(()=>
                  Text(
                   "$count",
                   style: TextStyle(fontSize: 30),
                 ),
               ),
              ElevatedButton(onPressed: (){
                count++;
              },style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white
              ), child: Text('click'))
            ],
          ),
        ),
      )
    );
  }
}
