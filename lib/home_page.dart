import 'package:demo_app/pdf_screen.dart';
import 'package:flutter/material.dart';

class HomePage1 extends StatelessWidget{
  const HomePage1({super.key});
  
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title:Text("pdf Demo"),
    ),
    body:Column(
      children:[
        ListTile(
          leading:CircleAvatar(child:Center(child:Text("1"),),),
          title: Text("Open pdf from asset"),
          trailing: TextButton(child:Text("open") ,onPressed:(){
            Navigator.push(context, MaterialPageRoute(builder:(context) => PdfView(),));
          }, ),
        ),
      ],
      ),
   );
  }
}