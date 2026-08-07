import 'package:exams/features/auth/domain/entities/response/user_entity.dart';

class ProfileDataResponse {
  final String? message;
  final UserEntity? user;

  ProfileDataResponse({this.message, this.user});
}
