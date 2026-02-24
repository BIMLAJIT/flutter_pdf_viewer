import 'package:demo_app/pdfViewerScreen.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
// Source - https://stackoverflow.com/a/76736046
// Posted by Giraldi
// Retrieved 2026-02-23, License - CC BY-SA 4.0

import 'package:device_info_plus/device_info_plus.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Loader")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => openPDF(context),
          child: const Text("Pick & Open PDF"),
        ),
      ),
    );
  }
}


 
  Future<bool> requestPermission() async {

   var permission =    PermissionStatus.granted;
   print("permission   :::::::::::::::::: $permission");
    
 
    if(permission == PermissionStatus.granted ){
     return true;
    }else{
         var status = await Permission.storage.request();
   print("permission request :: status :: $status");
    return status.isGranted;
    }
 
  }

 
  Future<String?> pickPDF() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      return result.files.single.path;
    }
    return null;
  }

  
  void openPDF(BuildContext context) async {
    bool permitted = await requestPermission();


    print(" permission status ::: $permitted");

    if (!permitted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission Denied")),
      );
      return;
    }

    String? path = await pickPDF();

    if (path != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewerScreen(path: path),
        ),
      );
    }
  }

