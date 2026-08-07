import 'package:flutter/material.dart';

class ProfileImagePickerBottomSheet extends StatelessWidget {
  const ProfileImagePickerBottomSheet({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: const Text("Take Photo"),
            onTap: onCameraTap,
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text("Choose From Gallery"),
            onTap: onGalleryTap,
          ),
        ],
      ),
    );
  }
}
