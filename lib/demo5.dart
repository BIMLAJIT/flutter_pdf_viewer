import 'package:flutter/material.dart';

class Mypage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text("Hello"),
    ),
    // body: Container(
    //   color: Colors.blueAccent,
    //   margin: EdgeInsets.all(11),
    //   child:Padding(
    //     padding: EdgeInsets.only(bottom: 11,right: 2,left: 13,top: 11),
    //     child: Text("page",style:TextStyle(fontSize:25,color:Colors.white)),
    //   ),
    // ),
    body: Container(
      height: 100,
      width:100,
      child: CircleAvatar(
        backgroundImage: AssetImage("assets/images/minphoto.jpg"),
      ),
    ),
   );
  }
  
}