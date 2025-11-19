import 'package:flutter/material.dart';
import 'pages/complete_form_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Form Example',
      theme: ThemeData(primarySwatch: Colors.indigo),
      // Force LTR for entire app:
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: child!,
        );
      },
      home: const CompleteFormPage(),
    );
  }
}
