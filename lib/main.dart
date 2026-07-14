import 'package:flutter/material.dart';
import 'package:sampark_web_26/Config/Themes.dart';
import 'package:sampark_web_26/Pages/WebHomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Sampark Web 2026",
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.dark,
      home: WebHomePage(),
    );
  }
}
