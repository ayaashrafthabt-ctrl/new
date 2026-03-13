import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'home.dart';
class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text('About The App'),),
 body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.sign_language,
                size: 80,
                color: Colors.blue,
              ),
            ),

            const  SizedBox(height: 16),

            // App Name
                  const Text(
              'إشارتك',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),

            // Slogan
            const Text(
              'Connecting the Deaf Easily',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
       ),
            ),

            const SizedBox(height: 30),
            // Main Text (One Block)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const Text(
                'تطبيق "إشارتك" هو تطبيق مبتكر يهدف إلى تسهيل التواصل بين الصم والبكم وباقي أفراد المجتمع، '
                'من خلال توفير أدوات ذكية لترجمة لغة الإشارة إلى نص أو صوت بطريقة بسيطة وسهلة الاستخدام. '
                '\n\n'
                'يسعى التطبيق إلى دعم لغة الإشارة العربية ونشر الوعي بأهمية دمج ذوي الهمم في المجتمع، '
                'كما يوفر قاموسًا مبسطًا للغة الإشارة يعتمد على الصور والفيديو لتسهيل التعلم والاستخدام. '
                '\n\n'
                'تم تصميم التطبيق بواجهة عصرية وبسيطة تضمن تجربة استخدام مريحة، '
                'مع إمكانية تطويره مستقبلًا لإضافة الترجمة الفورية للإشارات باستخدام تقنيات الذكاء الاصطناعي.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.5,
                  height: 1.6,
                ),
              ),
            ),

            const
            SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 10),

            const Text(
              'تم تطوير التطبيق ضمن مشروع تخرج',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
 