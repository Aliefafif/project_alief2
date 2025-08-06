import 'package:flutter/material.dart';
import 'package:project_alief2/services/auth_service.dart';
import 'package:project_alief2/pages/auth/login_screen.dart';
class HomeScreen extends StatelessWidget {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await _authService.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );
            },
          )
        ],
      ),
      body: Center(child: Text("Welcome Home!")),
    );
  }
}
