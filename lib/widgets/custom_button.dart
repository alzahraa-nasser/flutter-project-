import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Size size;
  final Color fontColor;
  final Color color;
  final String? iconPath;
  final VoidCallback? onPressed;
  final bool hasShadow;
  final Color? borderColor;

  const CustomButton({
    super.key,
    required this.text,
    required this.size,
    required this.color,
    required this.fontColor,
    this.iconPath,
    this.onPressed,
    this.hasShadow = false,
    this.borderColor, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 2)
            : null,

        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  spreadRadius: 1,
                  blurRadius: 12,
                  offset: const Offset(0, 7),
                ),
              ]
            : [],
      ),
      child: ElevatedButton(
        onPressed: onPressed ?? () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPath != null)
              SvgPicture.asset(iconPath!, width: 24.w, height: 24.h),
            SizedBox(width: iconPath != null ? 10.w : 0),
            Text(
              text,
              style: TextStyle(
                color: fontColor,
                fontWeight: FontWeight.w700,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
