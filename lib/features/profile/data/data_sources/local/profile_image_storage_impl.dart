import 'dart:io';

import 'package:exams/features/profile/data/data_sources/local/profile_image_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: ProfileImageStorage)
class ProfileImageStorageImpl implements ProfileImageStorage {
  static const _profileImageKey = "profile_image";
  final SharedPreferences _prefs;

  ProfileImageStorageImpl(this._prefs);

  @override
  Future<String?> saveImage(String sourcePath) async {
    final appDir = await getApplicationDocumentsDirectory();

    final fileName = path.basename(sourcePath);

    final savedImage = File(path.join(appDir.path, fileName));

    if (await savedImage.exists()) {
      await savedImage.delete();
    }

    await File(sourcePath).copy(savedImage.path);

    await _prefs.setString(_profileImageKey, savedImage.path);

    return savedImage.path;
  }

  @override
  Future<String?> getImagePath() async {
    return _prefs.getString(_profileImageKey);
  }

  @override
  Future<void> deleteImage() async {
    final imagePath = _prefs.getString(_profileImageKey);

    if (imagePath != null) {
      final file = File(imagePath);

      if (await file.exists()) {
        await file.delete();
      }

      await _prefs.remove(_profileImageKey);
    }
  }
}
