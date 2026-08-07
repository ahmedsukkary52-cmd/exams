import 'dart:async';
import 'dart:io';

import 'package:exams/features/auth/domain/entities/response/user_entity.dart';
import 'package:exams/features/profile/presentation/widgets/profile_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/base/resources.dart';
import '../../../../core/di/di.dart';
import '../../../../core/theme/theme_app.dart';
import '../../domain/entities/request/update_profile_request.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_event.dart';
import '../cubit/profile_state.dart';
import '../cubit/profile_ui_event.dart';
import '../widgets/profile_image_picker_bottom_sheet.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ProfileCubit cubit = getIt();
  final _formKey = GlobalKey<FormState>();

  String _originalUserName = "";
  String _originalFirstName = "";
  String _originalLastName = "";
  String _originalEmail = "";
  String _originalPhone = "";

  void _fillForm(UserEntity? user) {
    _originalUserName = user?.username ?? "";
    _originalFirstName = user?.firstName ?? "";
    _originalLastName = user?.lastName ?? "";
    _originalEmail = user?.email ?? "";
    _originalPhone = user?.phone ?? "";

    userNameController.text = _originalUserName;
    firstNameController.text = _originalFirstName;
    lastNameController.text = _originalLastName;
    emailController.text = _originalEmail;
    phoneController.text = _originalPhone;
  }

  void _onUpdatePressed() {
    if (!_formKey.currentState!.validate()) return;

    cubit.doIntent(
      UpdateProfilePressed(
        UpdateProfileRequest(
          username: userNameController.text.trim(),
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          email: emailController.text.trim(),
          phone: phoneController.text.trim(),
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _showProfileUpdated() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Profile updated successfully"),
      ),
    );
  }

  void _onFormChanged() {
    final hasChanges =
        userNameController.text.trim() != _originalUserName ||
        firstNameController.text.trim() != _originalFirstName ||
        lastNameController.text.trim() != _originalLastName ||
        emailController.text.trim() != _originalEmail ||
        phoneController.text.trim() != _originalPhone;

    cubit.doIntent(ProfileFormChanged(hasChanges));
  }

  void _addListeners() {
    userNameController.addListener(_onFormChanged);
    firstNameController.addListener(_onFormChanged);
    lastNameController.addListener(_onFormChanged);
    emailController.addListener(_onFormChanged);
    phoneController.addListener(_onFormChanged);
  }

  void _removeListeners() {
    userNameController.removeListener(_onFormChanged);
    firstNameController.removeListener(_onFormChanged);
    lastNameController.removeListener(_onFormChanged);
    emailController.removeListener(_onFormChanged);
    phoneController.removeListener(_onFormChanged);
  }

  void _loadProfile() {
    cubit.doIntent(LoadProfileData());
  }

  void _initializeUiEvents() {
    _subscription = cubit.uiEvents.listen((event) {
      switch (event) {
        case ProfileLoaded():
          _removeListeners();

          final user = event.data.user;

          _fillForm(user);

          _addListeners();

          cubit.doIntent(ProfileFormChanged(false));

        case ShowProfileError():
          _showError(event.message);

        case ProfileUpdated():
          _removeListeners();
          _fillForm(event.data.user);
          _addListeners();
          _showProfileUpdated();
      }
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();

    final image = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image == null) return;

    cubit.doIntent(
      ProfileImageChanged(
        File(image.path),
      ),
    );
  }

  void _showImagePickerBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) =>
          ProfileImagePickerBottomSheet(
            onCameraTap: () async {
              Navigator.pop(context);
              await _pickImage(ImageSource.camera);
            },
            onGalleryTap: () async {
              Navigator.pop(context);
              await _pickImage(ImageSource.gallery);
            },
          ),
    );
  }

  final userNameController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  late final StreamSubscription<ProfileUiEvent> _subscription;

  @override
  void initState() {
    super.initState();

    _addListeners();
    _initializeUiEvents();
    _loadProfile();
  }

  @override
  void dispose() {
    _subscription.cancel();

    _removeListeners();

    userNameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cubit,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Profile', style: ThemeApp.text.medium20black),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          buildWhen: (previous, current) {
            return previous.profileData.status != current.profileData.status ||
                previous.hasChanges != current.hasChanges ||
                previous.isUpdating != current.isUpdating ||
                previous.profileImage != current.profileImage;
          },
          builder: (context, state) {
            if (state.profileData.status == ResourceStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            return ProfileForm(
              formKey: _formKey,
              userNameController: userNameController,
              firstNameController: firstNameController,
              lastNameController: lastNameController,
              emailController: emailController,
              phoneController: phoneController,
              hasChanges: state.hasChanges,
              onChangePassword: () {},
              onChangeImage: _showImagePickerBottomSheet,
              isUpdating: state.isUpdating,
              onUpdate: _onUpdatePressed,
              imageFile: state.profileImage,
            );
          },
        ),
      ),
    );
  }
}
