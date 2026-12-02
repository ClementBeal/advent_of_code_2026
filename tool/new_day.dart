import 'dart:io';

import 'package:aoc/input.dart';

/// Usage : dart run tool/new_day.dart [jour]   (par défaut : le jour suivant)
void main(List<String> args) {
  final existing = Directory('lib/days')
      .listSync()
      .map((f) => RegExp(r'day(\d+)\.dart$').firstMatch(f.path))
      .nonNulls
      .map((m) => int.parse(m[1]!))
      .toSet();
  final day = args.isEmpty
      ? (existing.isEmpty ? 1 : existing.reduce((a, b) => a > b ? a : b) + 1)
      : int.parse(args.first);

  _createIfAbsent('lib/days/${_file(day)}.dart', _solution(day));
  _createIfAbsent('test/${_file(day)}_test.dart', _test(day));
  _createIfAbsent(inputFile(day).path, '');
  _writeRegistry(({...existing, day}).toList()..sort());
}

String _file(int day) => 'day${day.toString().padLeft(2, '0')}';
String _class(int day) => 'Day${day.toString().padLeft(2, '0')}';

void _createIfAbsent(String path, String content) {
  final file = File(path);
  if (file.existsSync()) return print('Existe déjà : $path');
  file
    ..createSync(recursive: true)
    ..writeAsStringSync(content);
  print('Créé : $path');
}

void _writeRegistry(List<int> days) {
  File('lib/days.dart').writeAsStringSync('''
// Généré par tool/new_day.dart, ne pas modifier à la main.
import 'day.dart';
${days.map((d) => "import 'days/${_file(d)}.dart';").join('\n')}

final days = <int, Day>{
${days.map((d) => '  $d: ${_class(d)}(),').join('\n')}
};
''');
}

String _solution(int day) =>
    '''
import '../day.dart';

class ${_class(day)} extends Day {
  @override
  Object? part1(String input) {
    return null;
  }

  @override
  Object? part2(String input) {
    return null;
  }
}
''';

String _test(int day) =>
    '''
import 'helpers.dart';

void main() {
  testDay(
    $day,
    example: \'\'\'
\'\'\',
    examplePart1: null,
    examplePart2: null,
    inputPart1: null,
    inputPart2: null,
  );
}
''';
