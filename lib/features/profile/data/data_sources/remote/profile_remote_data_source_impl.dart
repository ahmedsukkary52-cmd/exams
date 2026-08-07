import 'package:exams/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:exams/features/profile/data/models/request/update_profile_request_dto.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/network/api_services/api_services.dart';
import '../../models/response/profile_data_response_dto.dart';

@Injectable(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiServices apiServices;

  ProfileRemoteDataSourceImpl(this.apiServices);

  @override
  Future<ProfileDataResponseDto> getProfileData() {
    return apiServices.getProfileData();
  }

  @override
  Future<ProfileDataResponseDto> updateProfile(
      UpdateProfileRequestDto request) {
    return apiServices.updateProfile(request);
  }
}
