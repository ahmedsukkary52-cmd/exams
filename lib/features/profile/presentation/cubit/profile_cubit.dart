import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/resources.dart';
import '../../../../../core/network/api_result.dart';
import '../../data/data_sources/local/profile_image_storage.dart';
import '../../domain/use_case/get_profile_data_use_case.dart';
import '../../domain/use_case/update_profile_use_case.dart';
import 'profile_event.dart';
import 'profile_state.dart';
import 'profile_ui_event.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getProfileDataUseCase, this._updateProfileUseCase,
      this._profileImageStorage)
      : super(
    ProfileState(
      profileData: Resource.initial(),
    ),
  );

  final GetProfileDataUseCase _getProfileDataUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;
  final ProfileImageStorage _profileImageStorage;

  final _uiEvents = StreamController<ProfileUiEvent>.broadcast();

  Stream<ProfileUiEvent> get uiEvents => _uiEvents.stream;

  Future<void> doIntent(ProfileEvent event) async {
    switch (event) {
      case LoadProfileData():
        await _loadProfileData();

      case ProfileFormChanged():
        emit(state.copyWith(hasChanges: event.hasChanges));

      case UpdateProfilePressed():
        await _updateProfile(event);

      case ProfileImageChanged():
        await _onProfileImageChanged(event);
    }
  }

  Future<void> _onProfileImageChanged(ProfileImageChanged event) async {
    final imagePath = await _profileImageStorage.saveImage(event.image.path);

    if (imagePath == null) return;

    emit(
      state.copyWith(
        profileImage: File(imagePath),
      ),
    );
  }

  Future<void> _updateProfile(UpdateProfilePressed event) async {
    emit(state.copyWith(isUpdating: true));

    final result = await _updateProfileUseCase(event.request);

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            profileData: Resource.success(result.data),
            hasChanges: false,
            isUpdating: false,
          ),
        );
        _uiEvents.add(ProfileUpdated(result.data));

      case Failure():
        emit(
          state.copyWith(
            isUpdating: false,
          ),
        );
        _uiEvents.add(
          ShowProfileError(result.error.message ?? "Something went wrong"),
        );
    }
  }

  Future<void> _loadProfileData() async {
    emit(state.copyWith(profileData: Resource.loading()));

    final result = await _getProfileDataUseCase();

    switch (result) {
      case Success():
        emit(state.copyWith(profileData: Resource.success(result.data)));

        final imagePath = await _profileImageStorage.getImagePath();

        if (imagePath != null) {
          emit(
            state.copyWith(
              profileImage: File(imagePath),
            ),
          );
        }

        _uiEvents.add(ProfileLoaded(result.data));

      case Failure():
        emit(
          state.copyWith(
            profileData: Resource.error(
              message: result.error.message,
              exception: result.error.exception,
            ),
          ),
        );

        _uiEvents.add(
          ShowProfileError(result.error.message ?? "Something went wrong"),
        );
    }
  }

  @override
  Future<void> close() async {
    await _uiEvents.close();
    return super.close();
  }
}
