import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:eshartak_new/login/singup/forgetpassword.dart';
import 'package:shared_preferences/shared_preferences.dart';



class VerifyCode extends StatefulWidget {
final ThemeMode currentMode;
  final Function(ThemeMode) onThemeChanged;

  const VerifyCode({
    Key? key,
    required this.currentMode,
    required this.onThemeChanged,
  }) : super(key: key);
  @override
  State<VerifyCode> createState() => _VerifyCodeState();
}

class _VerifyCodeState extends State<VerifyCode> {
  TextEditingController pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
   onPressed: () {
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

  ),
),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),

           Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Verify Code'.tr(),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

           Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'We will send you a message to your SMS and email, if something goes wrong, please contact us'.tr(),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 60),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: PinCodeTextField(
              appContext: context,
              length: 4,
              controller: pinController,

              enableActiveFill: false,
              useHapticFeedback: false,

              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(20),
                fieldHeight: 75,
                fieldWidth: 70,

                inactiveColor: Colors.grey,
                activeColor: Colors.grey,
                selectedColor: Colors.grey,

                inactiveFillColor: Colors.transparent,
                activeFillColor: Colors.transparent,
                selectedFillColor: Colors.transparent,
              ),

              keyboardType: TextInputType.number,
            ),
          ),

          const SizedBox(height: 50),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Text(
                'Didn’t receive any code?'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
              Text(
                'Resend Again'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
