import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myfirstwtf_app/bottom_navigation.dart';
import 'package:myfirstwtf_app/firebase_options.dart';
import 'package:myfirstwtf_app/pages/forgot_password_page.dart';
import 'package:myfirstwtf_app/pages/login_page.dart';
// import 'package:myfirstwtf_app/home_page.dart';
import 'package:myfirstwtf_app/pages/onboarding_page.dart';
import 'package:myfirstwtf_app/pages/signup_page.dart';
import 'package:myfirstwtf_app/provider/user_notifier.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UserNotifier(),
      child: MaterialApp(
        title: 'Save A Life',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          textTheme: GoogleFonts.robotoTextTheme(),
        ),
        debugShowCheckedModeBanner: false,
        routes: {
          "/": (context) => OnboardingPage(),
          "/home": (context) => BottomNavigation(),
          "/login": (context) => LoginPage(),
          "/signup": (context) => SignupPage(),
          "/forgot": (context) => ForgotPasswordPage(),
        },
        //initialRoute: "/login",
        // home: BottomNavigation(),
      ),
    );
  }
}
