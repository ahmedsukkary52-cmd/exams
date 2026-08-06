import '../../../../../core/base/resources.dart';
import '../../domain/entities/profile_data_response.dart';

class ProfileState {
  final Resource<ProfileDataResponse> profileData;

  final bool hasChanges;

  const ProfileState({required this.profileData, this.hasChanges = false});

  ProfileState copyWith({
    Resource<ProfileDataResponse>? profileData,
    bool? hasChanges,
  }) {
    return ProfileState(
      profileData: profileData ?? this.profileData,
      hasChanges: hasChanges ?? this.hasChanges,
    );
  }
}
