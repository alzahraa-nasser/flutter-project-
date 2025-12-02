import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/core/constants.dart';
import 'package:mediverse/widgets/curved_top.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, onboardingRoute);
    });
  }

  @override
    Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
      ),
      body: Stack(
        children: [
          ClipPath(
            clipper: TopCurveClipper(),
            child: Container(
              height: size.height * 0.5 ,
              color: AppColors.background,
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: TweenAnimationBuilder(
              tween: Tween<double>(begin: -60, end: 40),
              duration: Duration(milliseconds: 2000),
              curve: Curves.easeOutBack,
              builder: (context, value, child) {
                return Padding(
                  padding: EdgeInsets.only(top: size.height * 0.08 + value),
                  child: child,
                );
              },
              child: Image.asset(
                "assets/imgs/logo.png",
                width: 327.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
