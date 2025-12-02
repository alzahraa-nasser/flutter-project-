import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mediverse/core/constants.dart';
import 'package:mediverse/services/vaildator_service.dart';
import 'package:mediverse/widgets/custom_TextFormField.dart';
import 'package:mediverse/widgets/custom_button.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/widgets/custom_text_box.dart';

class NationalIdScreen extends StatefulWidget {
  const NationalIdScreen({super.key});

  @override
  State<NationalIdScreen> createState() => _NationalIdScreenState();
}

class _NationalIdScreenState extends State<NationalIdScreen> {
  final TextEditingController nationalIdCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final nationalIdValidator = EgyptianNationalIdValidator();

  File? _imageFile;

  Future<void> _pickImageFromCamera() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 75,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: GestureDetector(
          child: const Icon(Icons.arrow_back_ios_new),
          onTap: () {
            Navigator.pushReplacementNamed(context, onboardingRoute);
          },
        ),
        title: Image.asset('assets/imgs/logo.png', width: 154.w, height: 40.h),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              /// HEADER + CAMERA
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 230.w,
                    child: Text(
                      'Welcome to MediVersa Hospital',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: _pickImageFromCamera,
                    borderRadius: BorderRadius.circular(80),
                    child: _imageFile == null
                        ? Image.asset(
                            'assets/imgs/camera.png',
                            width: 104.w,
                            height: 104.h,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            _imageFile!,
                            width: 104.w,
                            height: 104.h,
                            fit: BoxFit.cover,
                          ),
                  ),
                ],
              ),

              Text(
                'Please fill in your information below to complete your registration.',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 45.h),

              /// NATIONAL ID INPUT
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: CustomTextBox(text: "National ID"),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    flex: 5,
                    child: CustomTextFormField(
                      controller: nationalIdCtrl,
                      hintText: 'This field is optional',
                      validator: (value) => nationalIdValidator.validate(value),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 100.h),

              /// BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /// SUBMIT BUTTON
                  CustomButton(
                    text: "Submit",
                    size: Size(160.w, 34.h),
                    color: AppColors.primary,
                    fontColor: AppColors.white,
                    hasShadow: true,
                    onPressed: () {
                      if (_imageFile == null) {
                        if (formKey.currentState!.validate()) {
                          Navigator.pushNamed(
                            context,
                            fullRegistrationPageRoute,
                          );
                        }
                      }
                      else {
                        Navigator.pushNamed(context, homeScreenRoute);
                      }
                    },
                  ),

                  /// CLEAR BUTTON
                  CustomButton(
                    text: "Clear Form",
                    size: Size(160.w, 34.h),
                    color: AppColors.white,
                    fontColor: AppColors.primary,
                    hasShadow: true,
                    onPressed: () {
                      nationalIdCtrl.clear();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
