import 'dart:io';

void main() async {
  final destDir = Directory(r'c:\Users\Pc\Desktop\flutter_application_1\assets\audio');
  await destDir.create(recursive: true);

  final files = {
    r'صوت علامة صحيحة_ اجابة صحيحة _علامة صح ✅.mp3': 'correct.mp3',
    r'صوت علامه خطأ للمونتاج.mp3': 'wrong.mp3',
  };

  for (final entry in files.entries) {
    final src = File('C:\\Users\\Pc\\Downloads\\${entry.key}');
    final dest = File('${destDir.path}\\${entry.value}');
    if (await src.exists()) {
      await src.copy(dest.path);
      print('Copied ${entry.key} successfully');
    } else {
      print('Not found: ${src.path}');
    }
  }
}
