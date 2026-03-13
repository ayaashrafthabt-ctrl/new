import 'package:eshartak_new/login/singup/Signup.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'login/singup/login_page.dart';
import 'login/singup/welcome.dart';
import 'app-them.dart'; // ← أضفناه هنا
import 'package:shared_preferences/shared_preferences.dart';
import 'login/singup/forgetpassword.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const Eshartak(),
    ),
  );
}

class Eshartak extends StatefulWidget {
  const Eshartak({super.key});

  @override
  State<Eshartak> createState() => _EshartakState();
}

class _EshartakState extends State<Eshartak> {
  ThemeMode mode = ThemeMode.light;

  void updateTheme(ThemeMode newMode) {
    setState(() {
      mode = newMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: light,
      darkTheme: dark,
      themeMode: mode,

      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,

      home: Welcome(
        onThemeChanged: updateTheme,
      ),
    );
  }
}
