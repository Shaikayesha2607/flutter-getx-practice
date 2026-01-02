import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/user/user_controller.dart';
class UserView extends StatelessWidget {
   UserView({super.key});
  var userController = Get.put(UserController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx((){
        if(userController.isloading.value){
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
            itemCount: userController.usersList.length,
            itemBuilder:(context , index) {
              return Padding(padding: EdgeInsets.all(10),
              child: Container(
                color: Colors.lightBlueAccent,
                child: ListTile(
                  title: Text(userController.usersList[index].name),
                  subtitle: Text(userController.usersList[index].email),
                ),
              ),);
            }
            );
      }),
    );
  }
}
