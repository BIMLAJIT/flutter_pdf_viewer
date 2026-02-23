import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String name;
  
  const SecondPage({
    Key?key,
    required this.name,
   // required this.age,
  }):super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Page")),
      body: Center(
        child: ElevatedButton(
          child: Text(name),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
