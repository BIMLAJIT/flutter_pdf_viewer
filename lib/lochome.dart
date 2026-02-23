import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';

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
    var status = await Permission.storage.request();
    return status.isGranted;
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
          builder: (_) => PdfViewerScreen(path: path),
        ),
      );
    }
  }

