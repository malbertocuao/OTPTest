import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(OTPApp());
}

class OTPApp extends StatefulWidget {
  @override
  _OTPAppState createState() => _OTPAppState();
}

class _OTPAppState extends State<OTPApp> {
  bool _isCheckingToken = true;
  bool _hasToken = false;

  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  void _checkToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token');
    setState(() {
      _hasToken = token != null && token.isNotEmpty;
      _isCheckingToken = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingToken) {
      return MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return MaterialApp(
      title: 'OTPTest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // Modern readable font
      ),
      home: _hasToken ? HomeScreen() : LoginScreen(),
    );
  }
}
