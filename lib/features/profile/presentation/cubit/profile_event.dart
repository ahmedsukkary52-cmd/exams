sealed class ProfileEvent {}

class LoadProfileData extends ProfileEvent {}

class ProfileFormChanged extends ProfileEvent {
  final bool hasChanges;

  ProfileFormChanged(this.hasChanges);
}
