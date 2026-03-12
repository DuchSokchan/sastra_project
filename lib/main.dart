import 'package:flutter/material.dart';
import 'package:sastra_project/home_page.dart';
import 'package:sastra_project/widget/home_screen_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreenWidget(),
        '/home': (context) => HomePage(),
      },
    );
  }
}
