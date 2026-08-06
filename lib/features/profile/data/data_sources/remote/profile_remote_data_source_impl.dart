import 'package:exams/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/network/api_services/api_services.dart';
import '../../models/response/profile_data_response_dto.dart';

@LazySingleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiServices apiServices;

  ProfileRemoteDataSourceImpl(this.apiServices);

  @override
  Future<ProfileDataResponseDto> getProfileData() {
    return apiServices.getProfileData();
  }
}
