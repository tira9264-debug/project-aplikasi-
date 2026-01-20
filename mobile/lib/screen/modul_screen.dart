import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/materi_provider.dart';
import 'package:mobile/screen/pdf/pdf_viewer_screen.dart';

class ModulScreen extends ConsumerWidget {
  const ModulScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materiAsync = ref.watch(materiProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Modul Materi'),
      ),
      body: materiAsync.when(
        data: (list) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: list.length,
          itemBuilder: (context, i) {
            final m = list[i];
            return Card(
              child: InkWell( // Menggunakan InkWell agar area klik lebih sensitif
                onTap: () {
                  print("Membuka: ${m.modulUrl}");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PdfViewerScreen(
                        pdfPath: m.modulUrl, 
                        title: m.namaMateri,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      const Icon(Icons.picture_as_pdf, color: Colors.red, size: 30),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.namaMateri, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(m.modulUrl, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}