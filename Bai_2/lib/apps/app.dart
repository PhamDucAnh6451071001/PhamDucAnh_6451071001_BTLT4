import 'package:flutter/material.dart';
import '../views/personal_form_view.dart';

class PersonalFormApp extends StatelessWidget {
  const PersonalFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Thông Tin Cá Nhân',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const PersonalFormView(),
    );
  }
}
