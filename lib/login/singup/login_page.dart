import 'package:eshartak_new/Custom_Text_Filed.dart';
import 'package:eshartak_new/login/singup/Signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../privacy.dart';
import 'forgetpassword.dart';
import '../../home.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  final ThemeMode currentMode;
  final Function(ThemeMode) onThemeChanged;
  const Login({
    Key? key,
    required this.currentMode,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<Login> createState() => _loginState();
}

class _loginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isPasswordObscure = true;
  bool _isGoogleLoading = false; // ← متغير لودينج جوجل

  @override
  void initState() {
    super.initState();
    loadLanguage(); 
    checkIfLoggedIn(); 
  }

  void checkIfLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Home()),
      );
    }
  }

  void loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String langCode = prefs.getString('languageCode') ?? 'en';
    context.setLocale(Locale(langCode));
  }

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

    setState(() {});
  }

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
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.language, size: 30, color: Colors.red),
                  onPressed: toggleLanguage,
                ),
              ),

              // الصورة والكلمات
              Transform.translate(
                offset: const Offset(0, -65),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/Saly-12.png',
                      width: 265,
                      height: 265,
                      fit: BoxFit.contain,
                    ),
                    Transform.translate(
                      offset: const Offset(0, -29),
                      child: Text(
                        'Welcome Back'.tr(),
                        style: GoogleFonts.fredoka(
                          color: Colors.black,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -34),
                      child: Text(
                        'sign in to access your account'.tr(),
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // الفيلدات
              Transform.translate(
                offset: const Offset(0, -60),
                child: Column(
                  children: [
                    CustomTextFiled(
                      hintText: 'enter_email'.tr(),
                      suffixIcon: Icons.email_outlined,
                      controller: emailController,
                      isDarkMode: widget.currentMode == ThemeMode.dark,
                    ),
                    const SizedBox(height: 15),
                    CustomTextFiled(
                      hintText: 'Password'.tr(),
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
                    SizedBox(height: 7),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Forgetpassword(
                                currentMode: widget.currentMode,
                                onThemeChanged: widget.onThemeChanged,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Forget password ?'.tr(),
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // تسجيل الدخول عن طريق جوجل وفيسبوك
              Transform.translate(
                offset: const Offset(0, -35),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Divider(thickness: 2)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text('or login with'.tr(),
                                style: TextStyle(
                                  color: widget.currentMode == ThemeMode.dark
                                      ? Colors.white
                                      : Colors.black,
                                )),
                          ),
                          Expanded(child: Divider(thickness: 2)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // جوجل
                          GestureDetector(
                            onTap: () async {
                              setState(() {
                                _isGoogleLoading = true;
                              });

                              try {
                                final GoogleSignInAccount? googleUser =
                                    await GoogleSignIn().signIn();
                                if (googleUser == null) return;

                                final GoogleSignInAuthentication googleAuth =
                                    await googleUser.authentication;

                                final credential =
                                    GoogleAuthProvider.credential(
                                  accessToken: googleAuth.accessToken,
                                  idToken: googleAuth.idToken,
                                );

                                await FirebaseAuth.instance
                                    .signInWithCredential(credential);

                                final prefs =
                                    await SharedPreferences.getInstance();
                                await prefs.setBool('isLoggedIn', true);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          "Signed in with Google successfully!")),
                                );

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Home()),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text("Google Sign-In Failed: $e")),
                                );
                              } finally {
                                setState(() {
                                  _isGoogleLoading = false;
                                });
                              }
                            },
                            child: _isGoogleLoading
                                ? SizedBox(
                                    height: 40,
                                    width: 40,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 3,
                                    ),
                                  )
                                : Container(
                                    height: 40,
                                    width: 40,
                                    decoration:
                                        BoxDecoration(shape: BoxShape.circle),
                                    child: Image.asset(
                                      'assets/images/google.png',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                          ),

                          const SizedBox(width: 25),

                          // فيسبوك
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(shape: BoxShape.circle),
                            child: Image.asset(
                              'assets/images/facebook.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),

              // زرار Done
              Transform.translate(
                offset: const Offset(0, -20),
                child: Column(
                  children: [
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
                                  content: Text(
                                      "Please fill in email and password")),
                            );
                            return;
                          }

                          try {
                            await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                    email: email, password: password);

                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('isLoggedIn', true);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Logged in Successfully!")),
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => Home()),
                            );
                          } on FirebaseAuthException catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text("Login Failed: ${e.message}")),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Login Failed: $e")),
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
                                builder: (context) => Signup(
                                  currentMode: widget.currentMode,
                                  onThemeChanged: widget.onThemeChanged,
                                ),
                              ),
                            );
                          },
                          child: Text(
                            'Sign Up'.tr(),
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
