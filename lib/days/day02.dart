import '../day.dart';

class Day02 extends Day {
  @override
  Object? part1(String input, [String program = "roygbv"]) {
    int distance = 0;

    final distances = {
      "r": {"o": 1, "y": 2, "g": 3, "b": 4, "v": 5},
      "o": {"y": 1, "g": 2, "b": 3, "v": 4, "r": 5},
      "y": {"g": 1, "b": 2, "v": 3, "r": 4, "o": 5},
      "g": {"b": 1, "v": 2, "r": 3, "o": 4, "y": 5},
      "b": {"v": 1, "r": 2, "o": 3, "y": 4, "g": 5},
      "v": {"r": 1, "o": 2, "y": 3, "g": 4, "b": 5},
    };

    String cursor = "r";

    for (final letter in input.split("")) {
      if (cursor == letter) {
        distance += 6;
        continue;
      }

      distance += distances[cursor]![letter]!;
      cursor = letter;
    }

    return distance;
  }

  @override
  Object? part2(String input) {
    final counter = {
      "r":0,
      "v":0,
      "b":0,
      "g":0,
      "y":0,
      "o":0,
    };

    for (var letter in input.split("")) {
      counter.update(letter, (current) => current+1, ifAbsent: ()=> 1);
    }

    List<String> builder = [];

    for (var entry in counter.entries) {
      for (var i = 0; i < entry.value; i++) {
        builder.add(entry.key);
      }
    }



    return part1(builder.join());
  }
}
