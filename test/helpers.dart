import 'package:aoc/days.dart';
import 'package:aoc/input.dart';
import 'package:test/test.dart';

/// Une réponse attendue à `null` veut dire « pas encore connue » : le test
/// affiche le résultat sans le vérifier. `example2` sert quand l'énoncé donne
/// un autre exemple en partie 2.
void testDay(
  int number, {
  required String example,
  String? example2,
  required Object? examplePart1,
  required Object? examplePart2,
  required Object? inputPart1,
  required Object? inputPart2,
}) {
  final day = days[number]!;
  final file = inputFile(number);
  final input = file.existsSync() ? file.readAsStringSync() : '';

  void check(
    String name,
    Object? Function(String) solve,
    String input,
    Object? expected,
  ) {
    test(name, () {
      final answer = solve(input.trimRight());
      print('$name : $answer');
      if (expected != null) expect(answer, expected);
    });
  }

  check('exemple partie 1', day.part1, example, examplePart1);
  check('exemple partie 2', day.part2, example2 ?? example, examplePart2);
  check('input partie 1', day.part1, input, inputPart1);
  check('input partie 2', day.part2, input, inputPart2);
}
