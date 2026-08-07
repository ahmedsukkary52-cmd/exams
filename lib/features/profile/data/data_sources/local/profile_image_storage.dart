abstract interface class ProfileImageStorage {
  Future<String?> saveImage(String sourcePath);

  Future<String?> getImagePath();

  Future<void> deleteImage();
}
