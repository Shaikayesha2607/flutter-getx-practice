import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/next_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home:Scaffold(
        appBar: AppBar(
          title: Text('Getx- unnamed routing'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
              InkWell(
              onTap: (){
                Get.offAll(NextPage());

                // Get.off(NextPage());
                // route gets replaced and we cant go back
                },
                // onTap: ()async  {
                //   var a = await Get.to(()=> NextPage());
                //   print(a);

                  // Get.to(()=> NextPage(), arguments:"this is a main page data");

                  // Get.to(()=> NextPage(),
                  // duration: Duration(seconds: 3),
                  // curve: Curves.bounceInOut,
                  // transition:Transition.zoom);
                //},
                child: Container(
                  color: Colors.red,
                  width: 100,
                  height: 100,
                ),
              ),
              Text('Navigate to next Button')
            ],
          ),
        ),
      )
    );
  }
}
