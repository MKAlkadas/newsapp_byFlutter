import 'package:flutter/material.dart';
import 'package:newsapp/screens/login_screen.dart';
import 'package:newsapp/screens/news_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/tabs.dart' show TabsScreen;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool _isLoggedIn = false;

    Future<void> checkLoginStatus() async {
      final prefs = await SharedPreferences.getInstance();
      _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: DefaultTabController(
        length: 3,
        child: FutureBuilder(
          future: checkLoginStatus(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (_isLoggedIn) {
                return const NewsScreen();
              } else {
                return const LoginScreen();
              }
            } else {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
          },
        ),
      ),
    );
  }
}
