import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/core/constants.dart';
import 'package:mediverse/features/onboarding/widgets/slide_layout.dart';
import 'package:mediverse/widgets/curved_top.dart';
import 'package:mediverse/widgets/custom_button.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final List<String> imgs = [
    "assets/imgs/onboarding_1.png",
    "assets/imgs/onboarding_2.png",
    "assets/imgs/onboarding_3.png",
  ];

  final List<String> titles = [
    "Welcome to the future of healthcare",
    "We don't replace doctors-we empower them",
    "Our AI never sleeps-so your health is always supported",
  ];

  final List<String> subtitles = [
    "Artificial intelligence, human heart. Your journey begins here-with smarter, simpler medical care",
    "Every click brings you closer to faster, more accurate, and more compassionate care. Our system learns every day to serve you better.",
    "Smart insights. Faster decisions. Better outcomes. We use AI to make medicine more human.",
  ];

  int pageIndex = 1;
  final CarouselSliderController sliderController = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/imgs/logo.png', width: 154.w, height: 40.h),
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: CustomButton(
                text: 'Skip',
                size: Size(85.w, 25.h),
                fontColor: AppColors.black,
                color: AppColors.background.withOpacity(.6),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, nationalIdRoute);
                },
                borderColor: AppColors.black,
              ),
            ),
          ],
        ),
      ),

      body: CarouselSlider(
        carouselController: sliderController,
        options: CarouselOptions(
          initialPage: pageIndex,
          height: 600.h,
          viewportFraction: 1.0,
          disableCenter: true,

          onPageChanged: (index, reason) {
            if ((pageIndex == 1 && index == 0) ||
                (pageIndex == 3 && index == 4)) {
              sliderController.animateToPage(pageIndex);
              return;
            }

            setState(() => pageIndex = index);
          },
        ),

        items: List.generate(5, (index) {
          if (index == 0 || index == 4) {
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
                  Positioned.fill(
                    child: Container(), // empty content
                  ),
                ],
              ),
            );
          }

          final realIndex = index - 1;

          return SlideLayout(
            title: titles[realIndex],
            subtitle: subtitles[realIndex],
            image: imgs[realIndex],
            onNext: () {
              if (pageIndex == 3) {
                Navigator.pushReplacementNamed(context, nationalIdRoute);
              } else {
                sliderController.nextPage();
              }
            },
          );
        }),
      ),
    );
  }
}
