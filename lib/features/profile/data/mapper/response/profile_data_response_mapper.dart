import 'package:exams/features/auth/data/mappers/response/user_response_mapper.dart';
import 'package:exams/features/profile/data/models/response/profile_data_response_dto.dart';
import 'package:exams/features/profile/domain/entities/response/profile_data_response.dart';

extension ProfileDataResponseMapper on ProfileDataResponseDto {
  ProfileDataResponse toEntity() {
    return ProfileDataResponse(message: message, user: user?.toUserEntity());
  }
}
