
import 'package:demo_app/Home_Screen.dart';
import 'package:demo_app/demo.dart';
import 'package:demo_app/demo3.dart';
import 'package:demo_app/demo5.dart';
import 'package:demo_app/demojson.dart';
import 'package:demo_app/demolist.dart';
import 'package:demo_app/home_page.dart';
import 'package:demo_app/home_page1.dart';
import 'package:demo_app/lochome.dart';
import 'package:demo_app/login.dart';
import 'package:demo_app/pdf_screen.dart';
import 'package:demo_app/recipe.dart';
import 'package:demo_app/recipes.dart';
import 'package:flutter/material.dart';

void main(){
 runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
 home: RecipeHomePage(), 


 ));
}

// class FlutterApp extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title:"Flutter App",
//       debugShowCheckedModeBanner: false ,
//       theme: ThemeData(
//         primarySwatch: Colors.blue
//       ),
//       home: DashboardScreen(),
//     );
//   }

// }

// class DashboardScreen extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Dashboard"),
//       ),
//       body:Container(
//         height:double.infinity,
//         width:double.infinity,
//         color:Colors.yellow,
//         child:Center(
//         child:Container(
//           height: 100,
//           width: 100,
          
//           decoration: BoxDecoration(
//             color:Colors.green,
//             borderRadius: BorderRadius.circular(10),
//             border:Border.all(
//               color:Colors.red,
//               width:2,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 11,
//                 spreadRadius: 7,
//               )
//             ]
//           ),
//         )
//       )
//       )
//     );
//   }
  
// }
