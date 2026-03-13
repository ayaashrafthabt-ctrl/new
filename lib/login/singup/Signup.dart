import 'package:eshartak_new/Custom_Text_Filed.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../privacy.dart';
import 'login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Signup extends StatefulWidget {
  final ThemeMode currentMode;
  final Function(ThemeMode) onThemeChanged;

  const Signup({
    Key? key,
    required this.currentMode,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isPasswordObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // زر تغيير اللغة
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 30.0, right: 10.0),
                  child: IconButton(
                    icon: Icon(Icons.language, size: 30, color: Colors.red),
                    onPressed: () {
                      if (context.locale.languageCode == 'en') {
                        context.setLocale(const Locale('ar'));
                      } else {
                        context.setLocale(const Locale('en'));
                      }
                      setState(() {});
                    },
                  ),
                ),
              ),

              // الصورة الرئيسية
              Image.asset(
                'assets/images/Saly-12.png',
                width: 240,
                height: 240,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),

              // النص الترحيبي
              Text(
                'Get Started'.tr(),
                style: GoogleFonts.fredoka(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'by creating a free account.'.tr(),
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 25),

              // حقول البيانات
              CustomTextFiled(
                hintText: 'full_name'.tr(),
                suffixIcon: Icons.person_outline,
                  isDarkMode: widget.currentMode == ThemeMode.dark,
              ),
              const SizedBox(height: 15),
              CustomTextFiled(
                hintText: 'enter_email'.tr(),
                suffixIcon: Icons.email_outlined,
                controller: emailController,
                  isDarkMode: widget.currentMode == ThemeMode.dark,
              ),
              const SizedBox(height: 15),
              CustomTextFiled(
                hintText: 'phone_number'.tr(),
                suffixIcon: Icons.smartphone_outlined,
                  isDarkMode: widget.currentMode == ThemeMode.dark,
              ),
              const SizedBox(height: 15),
              CustomTextFiled(
                hintText: 'strong_password'.tr(),
                controller: passwordController,
                obscureText: _isPasswordObscure,
                suffixIcon: _isPasswordObscure
                    ? Icons.visibility_off
                    : Icons.visibility,
                onSuffixIconPressed: () {
                  setState(() {
                    _isPasswordObscure = !_isPasswordObscure;
                  });
                },
                  isDarkMode: widget.currentMode == ThemeMode.dark,
              ),
              const SizedBox(height: 30),

              // زر Done للتسجيل
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: GestureDetector(
                  onTap: () async {
                    String email = emailController.text.trim();
                    String password = passwordController.text.trim();

                    if (email.isEmpty || password.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill in email and password"),
                        ),
                      );
                      return;
                    }

                    try {
                      await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                              email: email, password: password);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Signed Up Successfully!")),
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Privacy()),
                      );
                    } on FirebaseAuthException catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Sign Up Failed: ${e.message}")),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Sign Up Failed: $e")),
                      );
                    }
                  },
                  child: Center(
                    child: Text(
                      'done'.tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'already_member'.tr(),
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Login(
                            currentMode: widget.currentMode,
                            onThemeChanged: widget.onThemeChanged,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'login_in'.tr(),
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
