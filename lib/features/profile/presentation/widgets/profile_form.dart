import 'dart:io';

import 'package:exams/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/validators/validators_app.dart';
import '../../../../core/widgets/app_elevated_button.dart';
import '../../../../core/widgets/app_text_form_field.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({
    super.key,
    required this.formKey,
    required this.userNameController,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
    required this.hasChanges,
    required this.onChangePassword,
    required this.onChangeImage,
    required this.onUpdate,
    required this.isUpdating,
    required this.imageFile,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController userNameController;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final bool hasChanges;
  final VoidCallback onChangePassword;
  final VoidCallback onChangeImage;
  final VoidCallback onUpdate;
  final bool isUpdating;
  final File? imageFile;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Column(
          spacing: 24.h,
          children: [
            ProfileAvatar(onTap: onChangeImage, imageFile: imageFile),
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
              isLoading: isUpdating,
              text: "Update",
              onPressed: hasChanges ? onUpdate : null,
            ),
          ],
        ),
      ),
    );
  }
}
