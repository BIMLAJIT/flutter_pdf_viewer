
import 'package:flutter/material.dart';


class FlutterApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"Flutter App",
      debugShowCheckedModeBanner: false ,
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
      home: DashboardScreen(),
    );
  }

}

class DashboardScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
      ),
      // body:Center(
      // child:InkWell(
      //   onTap: (){
      //     print("Container Clicked");
      //   },
      //   onLongPress: (){
      //     print("Container Long Pressed");
      //   },
      //   onDoubleTap: (){
      //     print("Container Double Tapped");
      //   },
      // child:Container(
      //   height: 300,
      //   width:300,
      //   color:Colors.yellow,
      //   child:Text("click here"),
        
      // ),
      // ),
      // )
      body:Row(
        mainAxisAlignment:MainAxisAlignment.center,
        children:[
          Container(
            height:100,
            width:50,
            color:Colors.blue,
          ),
          Container(
            height:100,
            width:50,
            color:Colors.red,
          ),
           Container(
            height:100,
            width:50,
            color:Colors.yellow,
          ),
           Container(
            height:100,
            width:50,
            color:Colors.green,
          ),
        ],
      )
    );
  }
  
}