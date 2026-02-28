import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/landmark.dart';
import '../widgets/landmark_card.dart';
import 'video_screen.dart';
import 'quiz_screen.dart';
import '../globals.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'splash_screen.dart';
import 'about_jordan_screen.dart';

class LandmarksScreen extends StatefulWidget {
  const LandmarksScreen({super.key});

  @override
  State<LandmarksScreen> createState() => _LandmarksScreenState();
}

class _LandmarksScreenState extends State<LandmarksScreen> {
  // التصنيفات المطلوبة في التطبيق
  List<String> get categories => isEnglishNotifier.value ? ['All', 'Historical', 'Nature'] : ['الكل', 'تاريخي', 'طبيعة'];
  // التصنيف المحدد حالياً
  late String selectedCategory = 'الكل';

  void _showSettingsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ValueListenableBuilder<bool>(
          valueListenable: isEnglishNotifier,
          builder: (context, isEnglish, child) {
            return ValueListenableBuilder<ThemeMode>(
              valueListenable: themeNotifier,
              builder: (context, currentTheme, child) {
                final isDark = currentTheme == ThemeMode.dark;
                return Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isEnglish ? 'Settings' : 'الإعدادات',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      // Theme Toggle
                      SwitchListTile(
                        title: Text(isEnglish ? 'Dark Mode' : 'الوضع الداكن'),
                        value: isDark,
                        onChanged: (value) {
                          themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                        },
                        secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                      ),
                      const Divider(),
                      // Language Toggle
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: Text(isEnglish ? 'Language' : 'اللغة'),
                        trailing: Text(
                          isEnglish ? 'English' : 'العربية',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        onTap: () {
                          // إغلاق القائمة السفلية
                          Navigator.pop(context);
                          // تغيير اللغة
                          isEnglishNotifier.value = !isEnglishNotifier.value;
                        },
                      ),
                      const Divider(),
                      // About Jordan
                      ListTile(
                        leading: const Icon(Icons.info),
                        title: Text(isEnglish ? 'About Jordan' : 'اعرف المزيد عن الأردن'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const AboutJordanScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isEnglishNotifier,
      builder: (context, isEnglish, child) {
        // تصفية المعالم بناءً على التصنيف المحدد
        List<Landmark> filteredLandmarks = dummyLandmarks.where((landmark) {
          if (selectedCategory == 'الكل' || selectedCategory == 'All') return true;
          return isEnglish ? landmark.categoryEn == selectedCategory : landmark.category == selectedCategory;
        }).toList();

        return Directionality(
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Theme.of(context).colorScheme.surface,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Theme.of(context).colorScheme.primary,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const SplashScreen()),
                  );
                },
              ),
              // عنوان التطبيق في الشريط العلوي
              title: Text(
                isEnglish ? 'Jordan Tourism' : 'سياحة اردننا',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              centerTitle: true,
              iconTheme: const IconThemeData(color: Colors.white),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => _showSettingsBottomSheet(context),
                ),
              ],
            ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // شريط التصنيفات
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = category == selectedCategory;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.onSurface,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            // العنوان: المعالم
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                isEnglish ? 'Highlights' : 'أبرز الأماكن',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            
            const SizedBox(height: 12),

            // عرض البيانات: نظام بطاقات المعالم
            Expanded(
              child: filteredLandmarks.isEmpty
                  ? Center(
                      child: Text(
                        isEnglish ? 'No landmarks in this category right now.' : 'لا يوجد معالم في هذا التصنيف حالياً.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      physics: const BouncingScrollPhysics(),
                      itemCount: filteredLandmarks.length,
                      itemBuilder: (context, index) {
                        return LandmarkCard(
                          landmark: filteredLandmarks[index],
                        );
                      },
                    ),
            ),
            
            // قسم التقييم
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 16.0, bottom: 20.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12, 
                    blurRadius: 10, 
                    offset: Offset(0, -4)
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    isEnglish ? 'Rate our app' : 'قيّم تطبيقنا',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RatingBar.builder(
                    initialRating: 0,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isEnglish 
                                ? 'Thank you for your rating: $rating' 
                                : 'شكراً لتقييمك: $rating'
                          ),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          onTap: (index) {
            if (index == 1) {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const VideoScreen()),
              );
            } else if (index == 2) {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const QuizScreen()),
              );
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: isEnglish ? 'Home' : 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.play_circle_filled),
              label: isEnglish ? 'Jordan Video' : 'فيديو الأردن',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.quiz),
              label: isEnglish ? 'Quiz' : 'الاختبار القصير',
            ),
          ],
        ),
      ),
    );
      },
    );
  }
}
