import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';

class Tr extends StatelessWidget {
  const Tr({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Translation'),
      ),
      body: Center(
        child: Text(
          'Welcome to Translation Page',
          style: TextStyle(fontSize: 20,
          ),
        ),
      ),
    );
  }
}
