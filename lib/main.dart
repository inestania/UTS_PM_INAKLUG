import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() => runApp(InaklugApp());

class InaklugApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inaklug',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
    );
  }
}

// Inestania Putri Yatman
// 41823010031