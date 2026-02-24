import 'dart:convert';
import 'package:flutter/material.dart';



class MyApp extends StatelessWidget {
  final String jsonString = '{"name":"Bimal","age":23,"gender":"male"}';

  @override
  Widget build(BuildContext context) {
    var data = jsonDecode(jsonString); 

    return Scaffold(
      
        appBar: AppBar(title: Text("JSON Example")),
        body: Center(
          child: Text(
            "Name: ${data["name"]}\nAge: ${data["age"]}\nGender:${data["gender"]}",
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    
  }
}