import 'package:eshartak_new/app-them.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MyWidget extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged; 
  const MyWidget({super.key, required this.onThemeChanged});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool isLight = true; // حالة الثيم الحالي

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // اللون حسب الثيم الحالي
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isLight = !isLight; // تغيّر الحالة locally
          });

          // نمرّر التغيير للـ MaterialApp الرئيسي
          widget.onThemeChanged(isLight ? ThemeMode.light : ThemeMode.dark);
        },
        child: Icon(isLight ? Icons.sunny : Icons.mode_night),
      ),
      body: Center(
        child: Text(
          "Hello Theem Page",
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge?.color,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
