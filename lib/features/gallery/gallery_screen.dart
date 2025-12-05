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
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedStatuses();
  }

  Future<void> _loadSavedStatuses() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final directory = await getExternalStorageDirectory();
      final statusDir = Directory('${directory!.path}/StatusSnap');

      if (await statusDir.exists()) {
        final statuses = await statusDir.list().toList();
        if (mounted) {
          setState(() {
            _savedStatuses = statuses.map((status) => File(status.path)).toList();
          });
        }
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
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
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _savedStatuses.isEmpty
              ? const Center(
                  child: Text('No saved statuses found.'),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                  ),
                  itemCount: _savedStatuses.length,
                  itemBuilder: (context, index) {
                    final status = _savedStatuses[index];
                    final isVideo = status.path.endsWith('.mp4');

                    return Semantics(
                      label: 'Saved ${isVideo ? 'video' : 'image'} status',
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MediaPreviewScreen(status: status),
                            ),
                          ).then((_) => _loadSavedStatuses());
                        },
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.file(status, fit: BoxFit.cover),
                            if (isVideo)
                              const Center(
                                child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 50),
                              ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.white),
                                tooltip: 'Delete Status',
                                onPressed: () => _deleteStatus(status),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
