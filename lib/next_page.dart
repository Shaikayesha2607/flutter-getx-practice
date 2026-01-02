import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Second Page'
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Get.back(result: 'this data is from next page');
                // Get.back();
              },
              child:Container(
                color: Colors.amberAccent,
                width: 100,
                height: 100,
                // child: Text(Get.arguments),
              ),
            ),
            Text('This is Second Page')
            ,
            // Text(Get.arguments)
          ],
        ),
      ),
    );
  }
}
