import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerScreen extends StatelessWidget {
  final String pdfPath;
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.pdfPath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.red,
      ),
      // Gunakan SfPdfViewer.asset karena filenya lokal
      body: SfPdfViewer.asset(
        pdfPath.trim(), // trim() untuk menghapus spasi tak sengaja dari Firestore
        onDocumentLoadFailed: (details) {
          print("Gagal memuat PDF: ${details.description}");
        },
      ),
    );
  }
}