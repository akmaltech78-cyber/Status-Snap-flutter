import 'dart:io';

class StatusService {
  final Directory _whatsAppDir = Directory('/storage/emulated/0/WhatsApp/Media/.Statuses');

  Future<List<File>> getStatuses() async {
    final isDirectoryExists = await _whatsAppDir.exists();

    if (isDirectoryExists) {
      final files = _whatsAppDir.listSync();
      return files.where((element) => element.path.endsWith('.jpg') || element.path.endsWith('.mp4')).map((e) => File(e.path)).toList();
    }
    return [];
  }
}
