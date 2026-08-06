import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/resources.dart';
import '../../../../../core/network/api_result.dart';
import '../../domain/use_case/get_profile_data_use_case.dart';
import 'profile_event.dart';
import 'profile_state.dart';
import 'profile_ui_event.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getProfileDataUseCase)
    : super(ProfileState(profileData: Resource.initial()));

  final GetProfileDataUseCase _getProfileDataUseCase;

  final _uiEvents = StreamController<ProfileUiEvent>.broadcast();

  Stream<ProfileUiEvent> get uiEvents => _uiEvents.stream;

  Future<void> doIntent(ProfileEvent event) async {
    switch (event) {
      case LoadProfileData():
        await _loadProfileData();

      case ProfileFormChanged():
        emit(state.copyWith(hasChanges: event.hasChanges));
        throw UnimplementedError();
    }
  }

  Future<void> _loadProfileData() async {
    emit(state.copyWith(profileData: Resource.loading()));

    final result = await _getProfileDataUseCase();

    switch (result) {
      case Success():
        emit(state.copyWith(profileData: Resource.success(result.data)));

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
