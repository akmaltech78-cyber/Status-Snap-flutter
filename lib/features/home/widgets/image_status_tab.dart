import 'dart:io';
import 'package:flutter/material.dart';
import 'package:statussnap/features/preview/media_preview_screen.dart';

class ImageStatusTab extends StatelessWidget {
  final List<File> statuses;

  const ImageStatusTab({super.key, required this.statuses});

  @override
  Widget build(BuildContext context) {
    final imageStatuses = statuses.where((status) => status.path.endsWith('.jpg')).toList();

    if (imageStatuses.isEmpty) {
      return const Center(child: Text('No image statuses found.'));
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
      ),
      itemCount: imageStatuses.length,
      itemBuilder: (context, index) {
        final status = imageStatuses[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MediaPreviewScreen(status: status),
              ),
            );
          },
          child: Image.file(status, fit: BoxFit.cover),
        );
      },
    );
  }
}
