import '../../models/request/update_profile_request_dto.dart';
import '../../models/response/profile_data_response_dto.dart';

abstract interface class ProfileRemoteDataSource {
  Future<ProfileDataResponseDto> getProfileData();

  Future<ProfileDataResponseDto> updateProfile(UpdateProfileRequestDto request);
}
