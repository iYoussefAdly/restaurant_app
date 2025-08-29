import 'package:flutter/material.dart';
import 'package:restaurant_app/screens/dashboard%20screen/home.dart';
import 'package:restaurant_app/screens/onboarding%20screens/Login_screen.dart';
import 'package:restaurant_app/screens/onboarding%20screens/Signup_screen.dart';
import 'package:restaurant_app/screens/onboarding%20screens/forgot_password.dart';
import 'package:restaurant_app/screens/onboarding%20screens/password_changed.dart';
import 'package:restaurant_app/screens/onboarding%20screens/reset_password.dart';
import 'package:restaurant_app/screens/onboarding%20screens/splash.dart';

Map<String, WidgetBuilder> appRoutes = {
  '/login': (context) => const LoginScreen(),
  '/signup': (context) => const SignUpScreen(),
  '/forgotPassword': (context) => const ForgotPasswordScreen(),
  '/resetPassword': (context) => const ResetPasswordScreen(),
  '/passwordChanged': (context) => const PasswordChangedScreen(),
   '/home': (context) => const HomeScreen(),
  '/splash':(context)=>  SplashScreen(),
};
