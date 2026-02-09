import 'package:entrepedia_demo/ReviewPage/reviewPage.dart';
import 'package:entrepedia_demo/ShowReportPage/showReportPage.dart';
import 'package:flutter/material.dart';

import 'homePage/homePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Home",
      theme: ThemeData(
        fontFamily: "Poppins",
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      // home: const homePage(title: 'Flutter Demo Home Page'),
      routes: {
        '/': (context) => HomePage(title: 'Home'),
        '/review': (context) => const ReviewPage(),
        '/showReport': (context) => const ShowReportPage(),
      },
    );
  }
}
