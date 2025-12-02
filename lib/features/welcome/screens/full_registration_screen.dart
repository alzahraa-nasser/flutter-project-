import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/features/welcome/widgets/custom_blood_type_drop_down_menu.dart';
import 'package:mediverse/features/welcome/widgets/custom_gender_drop_down_menu.dart';
import 'package:mediverse/features/welcome/widgets/custom_time_picker.dart';
import 'package:mediverse/widgets/custom_TextFormField.dart';
import 'package:mediverse/widgets/custom_button.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/widgets/custom_text_box.dart';

class FullRegistrationPage extends StatefulWidget {
  const FullRegistrationPage({super.key});

  @override
  State<FullRegistrationPage> createState() => _FullRegistrationPageState();
}

class _FullRegistrationPageState extends State<FullRegistrationPage> {
  final fullNameCtrl = TextEditingController();
  final nationalIdCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final chronicCtrl = TextEditingController();
  final allergiesCtrl = TextEditingController();
  final medicationCtrl = TextEditingController();

  @override
  void dispose() {
    fullNameCtrl.dispose();
    nationalIdCtrl.dispose();
    dobCtrl.dispose();
    addressCtrl.dispose();
    phoneCtrl.dispose();
    chronicCtrl.dispose();
    allergiesCtrl.dispose();
    medicationCtrl.dispose();
    super.dispose();
  }

  void clearAllInputs() {
    fullNameCtrl.clear();
    nationalIdCtrl.clear();
    dobCtrl.clear();
    addressCtrl.clear();
    phoneCtrl.clear();
    chronicCtrl.clear();
    allergiesCtrl.clear();
    medicationCtrl.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: Image.asset('assets/imgs/logo.png', width: 154.w, height: 40.h),
        leading: GestureDetector(
          child: Icon(Icons.arrow_back_ios_new),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 25.h),

              _inputRow("Full Name", fullNameCtrl),
              _gap(),
              _inputRow(
                "National ID",
                nationalIdCtrl,
                keyboard: TextInputType.number,
              ),
              _gap(),

              _buildGenderDobRow(),
              _gap(),

              _inputRow("Address", addressCtrl),
              _gap(),

              _buildBloodPhoneRow(),
              _gap(),

              _inputRow("Chronic Diseases", chronicCtrl),
              _gap(),
              _inputRow("Allergies", allergiesCtrl),
              _gap(),
              _inputRow("Current Medication", medicationCtrl),
              SizedBox(height: 25.h),

              _buildButtons(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Welcome to MediVersa Hospital",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 5),
        Text(
          "Please fill in your information below to complete registration.",
          style: TextStyle(
            color: AppColors.white,
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _inputRow(
    String label,
    TextEditingController controller, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Row(
      children: [
        Expanded(flex: 2, child: CustomTextBox(text: label)),
        SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: SizedBox(
            height: 35.h,
            child: CustomTextFormField(
              controller: controller,
              hintText: "This field is optional",
              keyboardType: keyboard,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderDobRow() {
    return Row(
      children: [
        Expanded(flex: 2, child: CustomTextBox(text: "Gender")),
        SizedBox(width: 8),
        Expanded(flex: 2, child: CustomGenderDropDownMenu()),
        SizedBox(width: 8),
        Expanded(flex: 2, child: CustomTextBox(text: "Date of Birth")),
        SizedBox(width: 8),
        Expanded(flex: 3, child: CustomTimePicker(isTime: false)),
      ],
    );
  }

  Widget _buildBloodPhoneRow() {
    return Row(
      children: [
        Expanded(flex: 2, child: CustomTextBox(text: "Blood Type")),
        SizedBox(width: 8),
        Expanded(flex: 2, child: CustomBloodTypeDropDownMenu()),
        SizedBox(width: 12),
        Expanded(flex: 2, child: CustomTextBox(text: "Phone Number")),
        SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: CustomTextFormField(
            controller: phoneCtrl,
            hintText: "Phone Number",
            keyboardType: TextInputType.phone,
          ),
        ),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            text: "Submit",
            size: Size(double.infinity, 50.h),
            color: AppColors.primary,
            fontColor: Colors.white,
            hasShadow: true,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: CustomButton(
            text: "Clear Form",
            size: Size(double.infinity, 50.h),
            color: Colors.white,
            fontColor: AppColors.primary,
            onPressed: clearAllInputs,
          ),
        ),
      ],
    );
  }

  SizedBox _gap() => SizedBox(height: 12.h);
}
