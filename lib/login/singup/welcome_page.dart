import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'login_page.dart';
import 'Signup.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../home.dart'; // ← تعديل: استيراد صفحة Home

class WelcomePage extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged; //دالة بتغير الثيم للتطبيق كله
  const WelcomePage({Key? key, required this.onThemeChanged}) : super(key: key);

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  ThemeMode currentMode = ThemeMode.light;


  void loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String langCode = prefs.getString('languageCode') ?? 'en';
    context.setLocale(Locale(langCode));
  }

  // دالة تغيير اللغة مع تخزينها
  void toggleLanguage() async {
    String newLangCode;
    if (context.locale.languageCode == 'ar') {
      newLangCode = 'en';
    } else {
      newLangCode = 'ar';
    }

    context.setLocale(Locale(newLangCode));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', newLangCode);

    setState(() {}); // تحديث الصفحة فورًا
  }

  @override
  Widget build(BuildContext context) {
    Color backgroundColor =
        // currentMode == ThemeMode.light ? const Color.fromARGB(255, 176, 158, 188) : Colors.black;
        currentMode == ThemeMode.light
        ?  const Color.fromARGB(255, 210, 200, 240)

            : Colors.black;

    Color textColor = Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 180),
                child: Center(
                  child: SizedBox(
                    width: 350, // ← كبّري الرقم براحتك
                    height: 350, // ← هنا التكبير الحقيقي
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/hallo.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Welcome".tr(),
                style: GoogleFonts.alexBrush(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Text(
                  "Let's register for the program".tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => Login(
                            currentMode: currentMode,
                            onThemeChanged: widget.onThemeChanged,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      "login".tr(),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => Signup(
                            currentMode: currentMode,
                            onThemeChanged: widget.onThemeChanged,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      "sign up".tr(),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),

          // زر تغيير اللون
          Positioned(
            top: 60,
            left: 10,
            child: IconButton(
              icon: Icon(
                currentMode == ThemeMode.light ? Icons.sunny : Icons.mode_night,
                size: 30,
                color: Colors.white,
              ),
              onPressed: () async {
                ThemeMode newMode = currentMode == ThemeMode.light
                    ? ThemeMode.dark
                    : ThemeMode.light;

                final prefs = await SharedPreferences.getInstance();
                await prefs.setString(
                    'themeMode', newMode == ThemeMode.light ? 'light' : 'dark');

                widget.onThemeChanged(newMode);

                setState(() {
                  currentMode = newMode;
                });
              },
            ),
          ),

          // زر تغيير اللغة
          Positioned(
            top: 60,
            right: 10,
            child: IconButton(
              icon: const Icon(Icons.language, size: 30),
              onPressed: toggleLanguage,
            ),
          ),
        ],
      ),
    );
  }
}
