import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';
import 'welcome_page.dart';
import '../../home.dart'; // ✅ إضافة: علشان نروح للـ Home

class Welcome extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;

  const Welcome({super.key, required this.onThemeChanged});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {

  @override
  void initState() {
    super.initState();
    loadLanguage();        // ✅ جديد: تحميل اللغة أول ما التطبيق يفتح
    checkLoginStatus();    // ✅ جديد: فحص هل المستخدم مسجل ولا لأ
  }

  // ❌ اتشالت:
  // loadSettingsAndNavigate
  // لأنها كانت بتودّي دايمًا على WelcomePage ومش بتشيك تسجيل الدخول

  // ✅ جديد: تحميل اللغة من SharedPreferences
  void loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String langCode = prefs.getString('languageCode') ?? 'en';
    context.setLocale(Locale(langCode));
  }

  // ✅ جديد: التحقق من تسجيل الدخول من الـ Splash
  void checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    // ⏳ مدة ظهور شاشة السبلاش
    await Future.delayed(const Duration(seconds: 2));

    if (isLoggedIn) {
      // ✅ لو مسجل دخول → على طول Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Home(),
        ),
      );
    } else {
      // ✅ لو مش مسجل → WelcomePage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => WelcomePage(
            onThemeChanged: widget.onThemeChanged,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(170, 116, 207, 1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Eshartak',
              style: TextStyle(
                color: Color.fromRGBO(70, 6, 114, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Connecting the Deaf Easily',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
