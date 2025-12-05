import 'dart:io';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:statussnap/core/services/file_service.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewScreen extends StatefulWidget {
  final File status;

  const MediaPreviewScreen({super.key, required this.status});

  @override
  State<MediaPreviewScreen> createState() => _MediaPreviewScreenState();
}

class _MediaPreviewScreenState extends State<MediaPreviewScreen> {
  late VideoPlayerController _videoPlayerController;
  final FileService _fileService = FileService();

  @override
  void initState() {
    super.initState();
    if (widget.status.path.endsWith('.mp4')) {
      _videoPlayerController = VideoPlayerController.file(widget.status)
        ..initialize().then((_) {
          setState(() {});
          _videoPlayerController.play();
        });
    }
  }

  @override
  void dispose() {
    if (widget.status.path.endsWith('.mp4')) {
      _videoPlayerController.dispose();
    }
    super.dispose();
  }

  void _saveStatus() async {
    await _fileService.saveStatus(widget.status);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Status saved to gallery!')),
      );
    }
  }

  void _shareStatus() {
    Share.shareXFiles([XFile(widget.status.path)]);
  }

  void _repostStatus() {
    Share.shareXFiles([XFile(widget.status.path)], text: 'Check out this status!');
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = widget.status.path.endsWith('.mp4');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
      ),
      body: Center(
        child: Semantics(
          label: isVideo ? 'Video status playback' : 'Image status preview',
          child: isVideo
              ? _videoPlayerController.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _videoPlayerController.value.aspectRatio,
                      child: VideoPlayer(_videoPlayerController),
                    )
                  : const CircularProgressIndicator()
              : Image.file(widget.status),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            tooltip: 'Save Status',
            onPressed: _saveStatus,
            heroTag: 'save',
            child: const Icon(Icons.save),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            tooltip: 'Share Status',
            onPressed: _shareStatus,
            heroTag: 'share',
            child: const Icon(Icons.share),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            tooltip: 'Repost Status',
            onPressed: _repostStatus,
            heroTag: 'repost',
            child: const Icon(Icons.replay_outlined),
          ),
        ],
      ),
    );
  }
}
