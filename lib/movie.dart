import 'package:get/get.dart';
///make class observable by making individual variables observalble
// class Movie {
//   var name ="Wanted".obs;
//   var ticket=200.obs;
// }

//make entire class observable
class Movie{
  String? name;
  int? ticket;
  Movie({required this.name,required this.ticket });
}