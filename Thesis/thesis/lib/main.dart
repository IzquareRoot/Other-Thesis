import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool loggedIn = false;

  void _onLogin() {
    setState(() {
      loggedIn = true;
    });
  }

  void _onLogout() {
    setState(() {
      loggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Receipt Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: loggedIn
          ? Home(onLogout: _onLogout)
          : AuthScreen(onLogin: _onLogin),
    );
  }
}
