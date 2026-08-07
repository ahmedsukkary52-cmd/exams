import '../../domain/entities/response/profile_data_response.dart';

sealed class ProfileUiEvent {}

class ProfileLoaded extends ProfileUiEvent {
  final ProfileDataResponse data;

  ProfileLoaded(this.data);
}

class ShowProfileError extends ProfileUiEvent {
  final String message;

  ShowProfileError(this.message);
}

class ProfileUpdated extends ProfileUiEvent {
  final ProfileDataResponse data;

  ProfileUpdated(this.data);
}