import 'package:get/get.dart';
import 'package:practice/models/usermodel.dart';
import 'package:practice/service/api_service.dart';

class UserController extends GetxController{
  var isloading = true.obs;
  var usersList = <UserModel>[].obs;

  fetchUsers() async {
    try{
      isloading(true);
      var userData = await ApiService().fetchUsersData();
      usersList.addAll(userData);
    }
    catch(e){
      print("error fetching users data $e");
    }
    finally{
      isloading(false);
    }
  }

  void onInit(){
    fetchUsers();
    super.onInit();
  }
}