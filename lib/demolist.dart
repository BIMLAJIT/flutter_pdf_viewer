
import 'package:flutter/material.dart';

void main(){
  runApp(ListApp());
}

class ListApp extends StatelessWidget{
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
    var names = ['Bimaljit','Deepak','Milan','sipu','sandeep'];
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
      ),
      // body:ListView(
      //   scrollDirection: Axis.horizontal,
      //   reverse: true,
      //   children:[
      //     Text('one',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),),
      //     Text('two',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),),
      //     Text('three',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),),
      //     Text('four',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),),
      //   ],
      // )
      body:ListView.builder(itemBuilder:(context,index)
      {
        return Text(names[index],style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),);
      },
      itemCount: names.length,
      itemExtent: 100,
      reverse: true,

      )
    );
  }
  
}