import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_page.dart';
import 'screens/registration_page.dart';
import 'screens/chat_page.dart';
import 'screens/dashboard_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const SplashScreen(),
  '/login': (context) => const LoginPage(),
  '/register': (context) => const RegistrationPage(),
  '/dashboard': (context) => const DashboardPage(),
  '/chat': (context) => const ChatPage(),
};
