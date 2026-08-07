import '../../../../core/network/api_result.dart';
import '../entities/request/update_profile_request.dart';
import '../entities/response/profile_data_response.dart';

abstract interface class ProfileRepository {
  Future<ApiResult<ProfileDataResponse>> getProfileData();

  Future<ApiResult<ProfileDataResponse>> updateProfile(
      UpdateProfileRequest request);
}
