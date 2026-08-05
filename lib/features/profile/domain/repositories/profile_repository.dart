import '../../../../core/network/api_result.dart';
import '../entities/profile_data_response.dart';

abstract class ProfileRepository {
  Future<ApiResult<ProfileDataResponse>> getProfileData();
}
