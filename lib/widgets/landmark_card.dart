import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/landmark.dart';
import '../globals.dart';

class LandmarkCard extends StatelessWidget {
  final Landmark landmark;

  const LandmarkCard({super.key, required this.landmark});

  @override
  Widget build(BuildContext context) {
    // نستخدم عنصر Card متوافق مع Material 3 لعرض البيانات بشكل أنيق ومظلل
    return GestureDetector(
      onLongPress: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (context) {
            return DraggableScrollableSheet(
              initialChildSize: 0.6,
              minChildSize: 0.4,
              maxChildSize: 0.9,
              expand: false,
              builder: (context, scrollController) {
                return SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 50,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        isEnglish ? landmark.nameEn : landmark.name,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isEnglish
                            ? (landmark.detailedInfoEn ?? landmark.descriptionEn)
                            : (landmark.detailedInfo ?? landmark.description),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                      // زر فتح الموقع في خرائط جوجل
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final Uri url = Uri.parse(landmark.mapUrl);
                            if (!await launchUrl(url)) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isEnglish
                                          ? 'Could not launch Maps'
                                          : 'تعذر فتح الخرائط',
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          icon: const Icon(Icons.map, color: Colors.white),
                          label: Text(
                            isEnglish ? 'Open in Maps' : 'عرض على الخريطة',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
      child: Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        height: 240, // جعل البطاقة أطول لتناسب المحتوى
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1) الخلفية: صورة المعلم
            Image.asset(
              landmark.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color.fromARGB(255, 82, 65, 65),
                child: const Icon(Icons.image_not_supported, size: 50),
              ),
            ),
            
            // 2) تدرج لوني (Gradient Overlay) لزيادة تباين النص مهما كانت ألوان الصورة
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.9), // داكن جداً بالأسفل
                      Colors.black.withOpacity(0.5),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // 3) تفاصيل المعلم فوق التدرج اللوني
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // العنوان
                    Text(
                      isEnglish ? landmark.nameEn : landmark.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // الموقع الجغرافي
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.white70,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isEnglish ? landmark.locationEn : landmark.location,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // وصف تفصيلي
                    Text(
                      isEnglish ? landmark.descriptionEn : landmark.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: Colors.white60,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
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
