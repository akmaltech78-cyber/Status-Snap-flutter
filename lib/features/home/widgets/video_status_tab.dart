import 'dart:io';
import 'package:flutter/material.dart';
import 'package:statussnap/features/preview/media_preview_screen.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoStatusTab extends StatelessWidget {
  final List<File> statuses;

  const VideoStatusTab({super.key, required this.statuses});

  Future<String?> _getThumbnail(String videoPath) async {
    return await VideoThumbnail.thumbnailFile(
      video: videoPath,
      imageFormat: ImageFormat.JPEG,
      quality: 25,
    );
  }

  @override
  Widget build(BuildContext context) {
    final videoStatuses = statuses.where((status) => status.path.endsWith('.mp4')).toList();

    if (videoStatuses.isEmpty) {
      return const Center(child: Text('No video statuses found.'));
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
      ),
      itemCount: videoStatuses.length,
      itemBuilder: (context, index) {
        final status = videoStatuses[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MediaPreviewScreen(status: status),
              ),
            );
          },
          child: FutureBuilder<String?>(
            future: _getThumbnail(status.path),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
                return Image.file(File(snapshot.data!), fit: BoxFit.cover);
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        );
      },
    );
  }
}
