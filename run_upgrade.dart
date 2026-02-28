import 'dart:io';

void main() async {
  print('Running flutter pub upgrade...');
  var res = await Process.run('flutter', ['pub', 'upgrade', '--major-versions']);
  File('pub_upgrade_out.txt').writeAsStringSync(res.stdout.toString() + res.stderr.toString());
  print('Done!');
}
