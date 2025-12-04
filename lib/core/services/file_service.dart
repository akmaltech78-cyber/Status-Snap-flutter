import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FileService {
  Future<String> get _localPath async {
    final directory = await getExternalStorageDirectory();
    return directory!.path;
  }

  Future<File> saveStatus(File status) async {
    final path = await _localPath;
    final newPath = '$path/StatusSnap';
    final newDirectory = Directory(newPath);

    if (!await newDirectory.exists()) {
      await newDirectory.create();
    }

    final fileName = status.path.split('/').last;
    final newFile = File('$newPath/$fileName');

    return await status.copy(newFile.path);
  }
}
