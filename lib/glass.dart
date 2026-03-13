import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';

class Glass extends StatelessWidget {
  const Glass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Glass'),
      ),
      body: Center(
        child: Text(
          'Welcome to Glass Page',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
