import 'dart:io';

import '../../../../../core/base/resources.dart';
import '../../domain/entities/response/profile_data_response.dart';

class ProfileState {
  final Resource<ProfileDataResponse> profileData;
  final bool hasChanges;
  final bool isUpdating;
  final File? profileImage;

  const ProfileState({
    required this.profileData,
    this.hasChanges = false,
    this.isUpdating = false,
    this.profileImage,
  });

  ProfileState copyWith({
    Resource<ProfileDataResponse>? profileData,
    bool? hasChanges,
    bool? isUpdating,
    File? profileImage,
  }) {
    return ProfileState(
      profileData: profileData ?? this.profileData,
      hasChanges: hasChanges ?? this.hasChanges,
      isUpdating: isUpdating ?? this.isUpdating,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}
