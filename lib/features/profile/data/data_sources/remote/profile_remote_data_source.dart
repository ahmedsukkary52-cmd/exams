import '../../models/response/profile_data_response_dto.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileDataResponseDto> getProfileData();
}
