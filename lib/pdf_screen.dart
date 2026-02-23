import 'package:flutter/material.dart';
//import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';


class PdfView extends StatelessWidget{
  const PdfView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text("Pdf View"),
        centerTitle: true,
      ),
      body: PDF().fromAsset(
        'assets/MCA_Syllabus 2023-25.pdf',
      ),
    );
  }
  
}