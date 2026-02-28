import 'package:flutter/material.dart';
import '../globals.dart';

class AboutJordanScreen extends StatelessWidget {
  const AboutJordanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isEnglishNotifier,
      builder: (context, isEnglish, child) {
        return Directionality(
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: Text(isEnglish ? 'About Jordan' : 'عن الأردن'),
              centerTitle: true,
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // صورة تعبيرية (يمكن استخدام صورة من الأصول إذا توفرت، أو مجرد مساحة ملونة)
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/petra.jpg'),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    isEnglish ? 'The Hashemite Kingdom of Jordan' : 'المملكة الأردنية الهاشمية',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    isEnglish
                        ? 'Jordan is a sovereign Arab state in Western Asia, on the East Bank of the Jordan River. '
                          'It is characterized by its rich history, diverse culture, and stunning natural landscapes. '
                          'From the ancient city of Petra to the lowest point on earth at the Dead Sea, Jordan offers '
                          'a unique blend of historical marvels and modern hospitality.\n\n'
                          'Tourism is one of the most important sectors of the Jordanian economy. The country is home '
                          'to numerous UNESCO World Heritage sites, beautiful desert landscapes in Wadi Rum, and the '
                          'coastal city of Aqaba on the Red Sea.'
                        : 'الأردن دولة عربية تقع في الشرق الأوسط، وتحديداً في الجزء الجنوبي من بلاد الشام، والشمالي '
                          'لشبه الجزيرة العربية. يتميز الأردن بتاريخه العريق وثقافته المتنوعة ومناظره الطبيعية الخلابة. '
                          'من مدينة البتراء الوردية القديمة إلى أخفض نقطة على وجه الأرض في البحر الميت، يقدم الأردن '
                          'مزيجاً فريداً من العجائب التاريخية وكرم الضيافة الحديث.\n\n'
                          'تعتبر السياحة من أهم قطاعات الاقتصاد الأردني. تضم البلاد العديد من مواقع التراث العالمي '
                          'التابعة لليونسكو، والمناظر الصحراوية الجميلة في وادي رم، ومدينة العقبة الساحلية على البحر الأحمر.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
