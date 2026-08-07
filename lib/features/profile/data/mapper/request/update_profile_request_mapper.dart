import 'package:exams/features/profile/data/models/request/update_profile_request_dto.dart';

import '../../../domain/entities/request/update_profile_request.dart';

extension UpdateProfileRequestMapper on UpdateProfileRequest {
  UpdateProfileRequestDto toDto() {
    return UpdateProfileRequestDto(
      username: username,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
    );
  }
}
