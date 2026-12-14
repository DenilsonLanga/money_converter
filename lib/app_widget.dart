import 'package:flutter/material.dart';
import 'package:money_converter/app/views/home_page.dart';
//import 'package:money_converter/home_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Colors.deepPurple,
          surface: Color(0xff0878FE),
          ),
        useMaterial3: true,
      ),
      home: HomePage()
    );
  }
}
