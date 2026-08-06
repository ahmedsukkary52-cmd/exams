import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/base/resources.dart';
import '../../../../core/di/di.dart';
import '../../../../core/theme/theme_app.dart';
import '../../../../core/validators/validators_app.dart';
import '../../../../core/widgets/app_elevated_button.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_event.dart';
import '../cubit/profile_state.dart';
import '../cubit/profile_ui_event.dart';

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
    _subscription = cubit.uiEvents.listen((event) {
      switch (event) {
        case ProfileLoaded():
          _removeListeners();

          final user = event.data.user;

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

          _addListeners();

          cubit.doIntent(ProfileFormChanged(false));

        case ShowProfileError():
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(event.message)));
      }
    });

    cubit.doIntent(LoadProfileData());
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
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.profileData.status == ResourceStatus.loading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return Scaffold(
            appBar: AppBar(
              title: Text('Profile', style: ThemeApp.text.medium20black),
            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Column(
                  spacing: 24.h,
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          backgroundColor: ThemeApp.colors.primary.shade100,
                          radius: 55,
                          child: Icon(
                            Icons.person_rounded,
                            size: 55,
                            color: ThemeApp.colors.whiteColor,
                          ),
                        ),
                        GestureDetector(
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color: ThemeApp.colors.primary.shade400,
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: 20,
                              color: ThemeApp.colors.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    AppTextFormField(
                      controller: userNameController,
                      label: "User Name",
                      hint: "Enter your user name",
                      validator: ValidatorsApp.validateUserName,
                    ),

                    Row(
                      spacing: 18.w,
                      children: [
                        Expanded(
                          child: AppTextFormField(
                            controller: firstNameController,
                            label: "First Name",
                            hint: "Enter first name",
                            validator: ValidatorsApp.validateFirstName,
                          ),
                        ),
                        Expanded(
                          child: AppTextFormField(
                            controller: lastNameController,
                            label: "Last Name",
                            hint: "Enter last name",
                            validator: ValidatorsApp.validateLastName,
                          ),
                        ),
                      ],
                    ),

                    AppTextFormField(
                      controller: emailController,
                      label: "Email",
                      hint: "Enter your email",
                      keyboardType: TextInputType.emailAddress,
                      validator: ValidatorsApp.validateEmail,
                    ),
                    AppTextFormField(
                      label: "Password",
                      hint: "Enter password",
                      readOnly: true,
                      initialValue: "**********",
                    ),
                    AppTextFormField(
                      controller: phoneController,
                      label: "Phone",
                      hint: "Enter your phone",
                      keyboardType: TextInputType.phone,
                      validator: ValidatorsApp.validatePhoneNumber,
                    ),
                    SizedBox(),
                    AppElevatedButton(
                      text: "Update",
                      onPressed: state.hasChanges
                          ? () {
                              // todo: Update
                            }
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
