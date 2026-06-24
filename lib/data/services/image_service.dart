import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Saves user-picked food images to app documents.
class ImageService {
  const ImageService();

  static const _subDir = 'food_images';
  static const _uuid = Uuid();

  Future<String?> pickAndSave({ImageSource source = ImageSource.gallery}) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source, imageQuality: 85);
    if (file == null) return null;
    return saveFile(File(file.path));
  }

  Future<String> saveFile(File source) async {
    final dir = await _imagesDir();
    final dest = File(p.join(dir.path, '${_uuid.v4()}.jpg'));
    await source.copy(dest.path);
    return dest.path;
  }

  Future<Directory> _imagesDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, _subDir));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }
}
