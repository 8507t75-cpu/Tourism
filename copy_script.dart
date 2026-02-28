import 'dart:io';

void main() async {
  final srcDir = Directory(r'C:\Users\Pc\Desktop\img');
  final destImgDir = Directory(r'c:\Users\Pc\Desktop\flutter_application_1\assets\images');
  final destVidDir = Directory(r'c:\Users\Pc\Desktop\flutter_application_1\assets\videos');

  await destImgDir.create(recursive: true);
  await destVidDir.create(recursive: true);

  final filesToCopy = {
    "عجلون.jpg": "ajloun.jpg",
    "وادي رم.jpg": "wadi_rum.jpg",
    "Petra.jpg": "petra.jpg",
    "البحر الميت.jpg": "dead_sea.jpg",
    "العقبة.jpg": "aqaba.jpg",
    "جبل القلعة.jpg": "amman_citadel.jpg",
  };

  for (final entry in filesToCopy.entries) {
    final src = File('${srcDir.path}\\${entry.key}');
    final dest = File('${destImgDir.path}\\${entry.value}');
    if (await src.exists()) {
      await src.copy(dest.path);
      print('Copied ${entry.key} to ${entry.value}');
    } else {
      print('File not found: \${src.path}');
    }
  }

  final srcVid = File('${srcDir.path}\\jordan.mp4');
  final destVid = File('${destVidDir.path}\\jordan.mp4');
  if (await srcVid.exists()) {
    await srcVid.copy(destVid.path);
    print('Copied jordan.mp4');
  } else {
    print('Video not found: \${srcVid.path}');
  }
}
