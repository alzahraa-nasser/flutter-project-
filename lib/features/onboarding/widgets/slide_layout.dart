import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/widgets/curved_top.dart';
import 'package:mediverse/widgets/custom_button.dart';

class SlideLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final VoidCallback onNext;

  const SlideLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          ClipPath(
            clipper: TopCurveClipper(),
            child: Container(
              height: size.height * 0.5,
              color: AppColors.background,
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 3.h),
            child: SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: size.width * 0.6,
                    child: Column(
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 83.h,
                    width: 105.w,
                    child: Image.asset(image, fit: BoxFit.fill),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 30,
            top: 175,
            child: CustomButton(
              text: "Next",
              size: Size(154.w, 41.h),
              fontColor: AppColors.white,
              onPressed: onNext,
              color: AppColors.primary,
              hasShadow: true
            ),
          ),
        ],
      ),
    );
  }
}
