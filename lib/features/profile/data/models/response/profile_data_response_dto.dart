import 'package:json_annotation/json_annotation.dart';

import '../../../../auth/data/models/response/user/user_dto.dart';

part 'profile_data_response_dto.g.dart';

@JsonSerializable()
class ProfileDataResponseDto {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "user")
  final UserDto? user;

  ProfileDataResponseDto({this.message, this.user});

  factory ProfileDataResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDataResponseDtoToJson(this);
}
