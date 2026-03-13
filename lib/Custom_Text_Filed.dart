import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
  final String hintText;
  final IconData suffixIcon;
  final TextEditingController? controller; //for username
  final bool obscureText; //for password
  final VoidCallback? onSuffixIconPressed; //for password اظهار او اخفاء ,دالة من غير return
  final bool isDarkMode;

  const CustomTextFiled({
    Key? key,
    required this.hintText,
    required this.suffixIcon,
    this.controller,
    this.obscureText = false,
    this.onSuffixIconPressed,
    this.isDarkMode = false, // قيمة افتراضية
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: TextStyle(
          color: isDarkMode ? Colors.white : Colors.black, // لون النص
        ),

        decoration: InputDecoration( // شكل الحقل بتاعنا
          filled: true,
          fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[200], // الخلفية
          hintText: hintText,
          hintStyle: TextStyle(
            color: isDarkMode ? Colors.white70 : Colors.grey[600], // لون الـ hint
          ),
          suffixIcon: IconButton(
            icon: Icon(
              suffixIcon,
              color: isDarkMode ? Colors.white : Colors.black, // لون الأيقونة
            ),
            onPressed: onSuffixIconPressed,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(19),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
            ),
            borderRadius: BorderRadius.circular(19),
          ),
          focusedBorder: OutlineInputBorder( // لما ادوس عليه
            borderSide: BorderSide(
              color: isDarkMode ? Colors.grey[500]! : Colors.grey[400]!,
            ),
            borderRadius: BorderRadius.circular(19),
          ),
        ),
      ),
    );
  }
}
