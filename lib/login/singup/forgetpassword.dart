import 'package:eshartak_new/Custom_Text_Filed.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eshartak_new/login/singup/VerifyCode.dart';
import 'package:eshartak_new/login/singup/Signup.dart';



class Forgetpassword extends StatefulWidget {
  final ThemeMode currentMode;
  final Function(ThemeMode) onThemeChanged;

  const Forgetpassword({
    Key? key,
    required this.currentMode,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 30),
          onPressed: () {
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
        ),
      ),
      body: Center(
        child: SingleChildScrollView( //مايحصلش overflow
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              Transform.translate( //حرّك الحاجة لفوق أو لتحت أو يمين أو شمال
                offset: const Offset(0, -150),
                child: Column(
                  children: [
                    Text(
                      'Forget Password'.tr(),
                      style: GoogleFonts.fredoka(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Enter your email below to receive a 4-digit reset code'
                          .tr(),
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Email'.tr(),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomTextFiled(
                      controller: emailController,
                      hintText: 'Enter Your Email'.tr(),
                      suffixIcon: Icons.email_outlined,
                        isDarkMode: widget.currentMode == ThemeMode.dark,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              GestureDetector(                     //بيخلي أي Widget قابل للضغط
                onTap: () async {
                  String email = emailController.text.trim();

                  if (email.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please enter your email")),
                    );
                    return;
                  }

                  try {
                    await FirebaseAuth.instance
                        .sendPasswordResetEmail(email: email);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Reset code sent to your email!"),
                      ),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VerifyCode(
                          currentMode: widget.currentMode,
                          onThemeChanged: widget.onThemeChanged,
                        ),
                      ),
                    );
                  } on FirebaseAuthException catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: ${e.message}")),
                    );
                  }
                },
                child: IntrinsicWidth( //يخلي عرض الزر على قد المحتوى مش الشاشة كلها
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 69,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        'Enter  Email'.tr(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
