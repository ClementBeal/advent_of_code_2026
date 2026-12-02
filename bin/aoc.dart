import 'dart:convert';
import 'dart:io';

import 'package:aoc/days.dart';
import 'package:aoc/input.dart';

const year = 2026;

/// Usage : dart run bin/aoc.dart [jour]   (par défaut : le dernier jour créé)
Future<void> main(List<String> args) async {
  final day = args.isEmpty ? days.keys.last : int.parse(args.first);
  final solution = days[day];
  if (solution == null) {
    stderr.writeln(
      'Jour $day introuvable. Crée-le avec : dart run tool/new_day.dart $day',
    );
    exit(1);
  }

  final input = await readInput(day);
  for (final (part, solve) in [(1, solution.part1), (2, solution.part2)]) {
    final watch = Stopwatch()..start();
    final answer = solve(input);
    print(
      'Jour $day, partie $part : $answer  (${watch.elapsedMilliseconds} ms)',
    );
  }
}

/// Lit inputs/dayNN.txt, en le téléchargeant d'abord s'il manque
/// (nécessite le cookie de session adventofcode.com dans AOC_SESSION).
Future<String> readInput(int day) async {
  final file = inputFile(day);
  if (file.existsSync()) {
    final content = (await file.readAsString()).trimRight();
    if (content.isNotEmpty) return content;
  }

  final session = Platform.environment['AOC_SESSION'];
  if (session == null) {
    stderr.writeln(
      '${file.path} est vide : colle ton input dedans ou définis AOC_SESSION.',
    );
    exit(1);
  }
  final client = HttpClient();
  try {
    final request = await client.getUrl(
      Uri.parse('https://adventofcode.com/$year/day/$day/input'),
    );
    request.headers
      ..set(HttpHeaders.cookieHeader, 'session=$session')
      ..set(HttpHeaders.userAgentHeader, 'aoc-dart-runner');
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode != 200) {
      stderr.writeln(
        'Téléchargement de l\'input impossible (${response.statusCode}) : $body',
      );
      exit(1);
    }
    await file.create(recursive: true);
    await file.writeAsString(body);
    return body.trimRight();
  } finally {
    client.close();
  }
}
