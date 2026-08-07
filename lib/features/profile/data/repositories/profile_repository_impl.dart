import 'package:exams/features/profile/domain/entities/request/update_profile_request.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/safe_call.dart';
import '../../domain/entities/response/profile_data_response.dart';
import '../../domain/repositories/profile_repository.dart';
import '../data_sources/remote/profile_remote_data_source.dart';
import '../mapper/request/update_profile_request_mapper.dart';
import '../mapper/response/profile_data_response_mapper.dart';

@Injectable(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<ProfileDataResponse>> getProfileData() {
    return safeCall(() async {
      final response = await remoteDataSource.getProfileData();
      return Success(response.toEntity());
    });
  }

  @override
  Future<ApiResult<ProfileDataResponse>> updateProfile(
      UpdateProfileRequest request) {
    return safeCall(() async {
      final response = await remoteDataSource.updateProfile(request.toDto());
      return Success(response.toEntity());
    });
  }
}
