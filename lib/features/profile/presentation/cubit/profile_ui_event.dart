import '../../domain/entities/profile_data_response.dart';

sealed class ProfileUiEvent {}

class ProfileLoaded extends ProfileUiEvent {
  final ProfileDataResponse data;

  ProfileLoaded(this.data);
}

class ShowProfileError extends ProfileUiEvent {
  final String message;

  ShowProfileError(this.message);
}
