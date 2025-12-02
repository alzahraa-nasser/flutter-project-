import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';

class CustomTextBox extends StatelessWidget {
  const CustomTextBox({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.h,
      width: 120.w,
      decoration: BoxDecoration(color: AppColors.lightblue),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: AppColors.white, fontSize: 10.sp),
        ),
      ),
    );
  }
}
