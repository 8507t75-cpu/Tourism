import 'dart:io';
void main() {
  File('dart_version.txt').writeAsStringSync(Platform.version);
}
