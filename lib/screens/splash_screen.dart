import 'package:flutter/material.dart';
import 'landmarks_screen.dart';
import '../globals.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  // دالة لتوجيه المستخدم للشاشة الثانية باختلاف اللغة
  // يمكننا مستقبلاً تمرير اللغة المختارة (Locale) إلى مزود الحالة (State Provider)
  void _navigateToNext(BuildContext context, String langCode) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        // مدة حركة الانتقال
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LandmarksScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // حركة انزلاق ناعمة من الأسفل للأعلى
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // تفعيل RTL كافتراضي في الشاشة الأولى قبل اختيار اللغة
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // خلفية أنيقة مع تدرج لوني
        body: Container(
          width: double.infinity, // لملء الشاشة بالكامل بالعرض
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer,
                Theme.of(context).colorScheme.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // الشعار (Logo) في المنتصف
              Container(
                width: 180,
                height: 180,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.4),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback icon if the image is not found yet
                      return Icon(
                        Icons.landscape,
                        size: 90,
                        color: Theme.of(context).colorScheme.primary,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // اسم التطبيق الجذاب
              Text(
                'سياحة اردننا',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12),

              Text(
                'اختر لغتك للمتابعة\nChoose your language',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 50),

              // زرا اختيار اللغة
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // الزر الأول (العربية)
                  ElevatedButton(
                    onPressed: () {
                      isEnglishNotifier.value = false;
                      _navigateToNext(context, 'ar');
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 18,
                      ),
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'العربية',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),

                  // الزر الثاني (English)
                  OutlinedButton(
                    onPressed: () {
                      isEnglishNotifier.value = true;
                      _navigateToNext(context, 'en');
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 18,
                      ),
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.primary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'English',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
