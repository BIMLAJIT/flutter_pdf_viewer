// import 'package:demo_app/home_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:http/http.dart' as http;
// class Recipes extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       appBar:AppBar(
//         title: Text("Recipe"),
//         body:,
//       ),
//     );
//   }
// }
// // class HomePage extends StatefulWidget {
// //   @override
// //   State<HomePage> createState() {
// //     return HomePageState();
// //   }
// // }

// // class HomePageState extends State<HomePage> {
// //   List<Recipe>dataList=[];
// //   bool isLoading=true;
// //   getdata
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('Home')),
// //       body: Center(child: Text("Hello")),
// //     );
// //   }
// // }

  

// class Recipe {
//   final int id;
//   final String name;
//   final String ingredients;
//   final int instructions;

//   Recipe(
//     this.id,
//     this.name,
//     this.ingredients,
//     this.instructions,
//   );
//   factory Recipe.fromMap(Map<String, dynamic> json) {
//     return Recipe(json['id'], json['name'], json['ingredients'], json['instructions']);
//   }
//   factory Recipe.fromJson(Map<String, dynamic> json) {
//     return Recipe(json['id'], json['name'], json['ingredients'], json['instructions']);
//   }
// }