import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';

class PdfViewerScreen extends StatelessWidget {
  final String path;
  const PdfViewerScreen({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Viewer")),
      body: PDF().fromPath(
        path,
        // loadingWidget: const Center(child: CircularProgressIndicator()),
        // errorWidget: (error) =>
        //     Center(child: Text("Error: ${error.toString()}")),
      ),
    );
  }
}