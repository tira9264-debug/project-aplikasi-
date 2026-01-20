import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/provider/materi_provider.dart';
import 'package:mobile/widget/drawer_menu.dart';
import 'package:mobile/screen/pdf/pdf_viewer_screen.dart';
import 'package:url_launcher/url_launcher.dart'; // Wajib diimport

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materiAsync = ref.watch(materiProvider);

    return Scaffold(
      drawer: const DrawerMenu(),
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Semua Materi'),
        actions: [
          // Logo Teknokrat dibuat besar dan proporsional
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16.0),
              child: Image.asset(
                'assets/logo_teknokrat.png',
                width: 150, // Ukuran lebar pas untuk header
                height: 45,  // Batasi tinggi agar rapi
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.school, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: materiAsync.when(
        data: (list) {
          if (list.isEmpty) return const Center(child: Text("Data Kosong"));
          final m = list[0]; 

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: "Searching Materi",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25), 
                      borderSide: BorderSide.none
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Text(m.namaMateri, 
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),

                // 2. Thumbnail Video (Bisa diklik untuk buka YouTube)
                GestureDetector(
                  onTap: () async {
                    final Uri url = Uri.parse(m.url.trim());
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.black, 
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            m.tumnaal.trim(),
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, e, s) => const Center(
                              child: Text("Gagal muat thumbnail", style: TextStyle(color: Colors.white))
                            ),
                          ),
                        ),
                        const Icon(Icons.play_circle_fill, color: Colors.white70, size: 60),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 3. Tombol Modul PDF (Bisa diklik)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PdfViewerScreen(
                          pdfPath: m.modulUrl.trim(),
                          title: m.namaMateri,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.picture_as_pdf, color: Colors.red, size: 30),
                        const SizedBox(width: 10),
                        Expanded(child: Text("Klik untuk Baca Modul PDF - ${m.namaMateri}")),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 4. Placeholder Kodingan
                const Text("Kodingan Contoh:", style: TextStyle(fontWeight: FontWeight.bold)),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[900], 
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: const Text(
                    "void main() {\n  runApp(const MyApp());\n}",
                    style: TextStyle(fontFamily: 'monospace', color: Colors.greenAccent),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}