import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/movie.dart';


void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  // This widget is the root of your application.
   //1type
 //var movie =Movie();
   //2nd type
   var movie = Movie(name: 'wanted',ticket: 200).obs;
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
                   // "${movie.name}",
                    //the above syntax wont work for 2nd type bcoz movie is observable object now
                    "${movie.value.name}",
                   style: TextStyle(fontSize: 30),
                 ),
               ),
              ElevatedButton(onPressed: (){
                //movie.name="Dhurandhar";
                //the aboe wil not assign dhurandhar to movie name bcoz movie name is rxstring dhurandhar is string
                // movie.name.value='Dhurandhar';
                //2nd
                movie.value.name="Stalin";
                movie.refresh();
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
