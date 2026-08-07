import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/response/profile_data_response.dart';
import '../repositories/profile_repository.dart';

@injectable
class GetProfileDataUseCase {
  final ProfileRepository repository;

  GetProfileDataUseCase(this.repository);

  Future<ApiResult<ProfileDataResponse>> call() {
    return repository.getProfileData();
  }
}
