import 'package:flutter/material.dart';
import '../views/survey_page.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Form Demo',
      debugShowCheckedModeBanner: false,
      home: SurveyPage(),
    );
  }
}