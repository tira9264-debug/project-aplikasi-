import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../provider/materi_provider.dart';
import '../widget/drawer_menu.dart';

class VideoScreen extends ConsumerWidget {
  const VideoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materiAsync = ref.watch(materiProvider);

    return Scaffold(
      drawer: const DrawerMenu(),
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Video Materi'),
      ),
      body: materiAsync.when(
        data: (list) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: list.length,
          itemBuilder: (context, i) {
            final m = list[i];
            return Card(
              child: ListTile(
                leading: Image.asset(m.tumnaal, width: 60),
                title: Text(m.namaMateri),
                trailing: const Icon(Icons.play_circle, color: Colors.red),
                onTap: () => launchUrl(Uri.parse(m.url)),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}
