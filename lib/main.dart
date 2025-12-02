import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/core/constants.dart';
import 'package:mediverse/features/Splash/screens/Splash_screen.dart';
import 'package:mediverse/features/home/home_screen.dart';
import 'package:mediverse/features/onboarding/screens/onboarding.dart';
import 'package:mediverse/features/welcome/screens/national_id_screen.dart';
import 'package:mediverse/features/welcome/screens/full_registration_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
     const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            fontFamily: 'Inter',
          ),

          debugShowCheckedModeBanner: false,
          title: 'Mediverse',
          initialRoute: splashScreenRoute,

          onGenerateRoute: (settings) {
            switch (settings.name) {
              case splashScreenRoute:
                return MaterialPageRoute(builder: (_) => SplashScreen());
              case onboardingRoute:
                return MaterialPageRoute(builder: (_) => Onboarding());
              case nationalIdRoute:
                return MaterialPageRoute(
                  builder: (_) => NationalIdScreen(),
                );
              case fullRegistrationPageRoute:
                return MaterialPageRoute(builder: (_) => FullRegistrationPage());
                case homeScreenRoute:
                return MaterialPageRoute(builder: (_) => HomeScreen());
              default:
                return null;
            }
          },
        );
      },
    );
  }
}
