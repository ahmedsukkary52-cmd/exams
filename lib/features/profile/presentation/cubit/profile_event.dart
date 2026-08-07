import 'dart:io';

import '../../domain/entities/request/update_profile_request.dart';

sealed class ProfileEvent {}

class LoadProfileData extends ProfileEvent {}

class ProfileFormChanged extends ProfileEvent {
  final bool hasChanges;

  ProfileFormChanged(this.hasChanges);
}

class UpdateProfilePressed extends ProfileEvent {
  final UpdateProfileRequest request;

  UpdateProfilePressed(this.request);
}

class ProfileImageChanged extends ProfileEvent {
  final File image;

  ProfileImageChanged(this.image);
}