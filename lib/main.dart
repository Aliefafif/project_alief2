import 'package:flutter/material.dart';
import 'package:project_alief2/pages/auth/login_screen.dart';
import 'package:project_alief2/pages/home_screen.dart';
import 'package:project_alief2/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authService = AuthService();
  final isLoggedIn = await authService.isLoggedIn();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: isLoggedIn ? HomeScreen() : LoginScreen(),
  ));
}
