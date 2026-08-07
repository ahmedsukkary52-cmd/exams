import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/request/update_profile_request.dart';
import '../entities/response/profile_data_response.dart';
import '../repositories/profile_repository.dart';

@injectable
class UpdateProfileUseCase {
  final ProfileRepository repository;

  const UpdateProfileUseCase(this.repository);

  Future<ApiResult<ProfileDataResponse>> call(UpdateProfileRequest request) {
    return repository.updateProfile(request);
  }
}
