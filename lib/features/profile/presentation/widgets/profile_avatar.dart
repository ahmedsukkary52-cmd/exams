import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/theme_app.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.onTap,
    required this.imageFile,
  });

  final VoidCallback onTap;
  final File? imageFile;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 55,
          backgroundColor: ThemeApp.colors.primary.shade100,
          backgroundImage: imageFile != null ? FileImage(imageFile!) : null,
          child: imageFile == null
              ? Icon(
                  Icons.person_rounded,
                  size: 55,
                  color: ThemeApp.colors.whiteColor,
                )
              : null,
        ),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: ThemeApp.colors.primary.shade400,
            ),
            child: Icon(
              Icons.camera_alt,
              size: 20,
              color: ThemeApp.colors.whiteColor,
            ),
          ),
        ),
      ],
    );
  }
}
