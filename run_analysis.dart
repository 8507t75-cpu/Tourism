import 'dart:io';

void main() async {
  var res = await Process.run('flutter', ['analyze', '--no-fatal-infos', '--no-fatal-warnings']);
  File('analysis_out.txt').writeAsStringSync(res.stdout.toString() + res.stderr.toString());
}
