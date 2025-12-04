import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:statussnap/features/preview/media_preview_screen.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<File> _savedStatuses = [];

  @override
  void initState() {
    super.initState();
    _loadSavedStatuses();
  }

  Future<void> _loadSavedStatuses() async {
    final directory = await getExternalStorageDirectory();
    final statusDir = Directory('${directory!.path}/StatusSnap');

    if (await statusDir.exists()) {
      final statuses = await statusDir.list().toList();
      setState(() {
        _savedStatuses = statuses.map((status) => File(status.path)).toList();
      });
    }
  }

  Future<void> _deleteStatus(File status) async {
    await status.delete();
    _loadSavedStatuses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gallery'),
      ),
      body: _savedStatuses.isEmpty
          ? const Center(
              child: Text('No saved statuses found.'),
            )
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: _savedStatuses.length,
              itemBuilder: (context, index) {
                final status = _savedStatuses[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MediaPreviewScreen(status: status),
                      ),
                    ).then((_) => _loadSavedStatuses());
                  },
                  child: Stack(
                    children: [
                      Image.file(status, fit: BoxFit.cover),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.white),
                          onPressed: () => _deleteStatus(status),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
