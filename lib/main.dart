import 'package:flutter/material.dart';
import 'package:spaceapp/app_theme.dart';
import 'package:spaceapp/splashScreen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppTheme.black,
        elevatedButtonTheme: AppTheme.elevatedButtonTheme,
      ),
      initialRoute: '/', // هذا مسار البداية
      routes: {
        '/': (context) => SplashScreen(),   // الصفحة الأولى
       // '/second': (context) => SecondScreen(), // الصفحة الثانية
      },
    );
  }
}
