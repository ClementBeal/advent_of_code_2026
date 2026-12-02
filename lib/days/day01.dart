import '../day.dart';

class Day01 extends Day {
  @override
  Object? part1(String input) {
    final numbers = input.trim().split('\n').map(int.parse);

    final counter = <int, int>{};

    for (var number in numbers) {
      if (counter.containsKey(number)) {
        counter[number] = counter[number]! + 1;
      } else {
        counter[number] = 1;
      }
    }

    final List<int> ids =
        (counter.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
            .take(3)
            .map((entry) => entry.key)
            .toList();

    return ids.reduce((a, b) => a * b);
  }

  @override
  Object? part2(String input) {
    
    final numbers = input.trim().split('\n').map(int.parse);

    final counter = <int, int>{};

    for (var number in numbers) {
      if (counter.containsKey(number)) {
        counter[number] = counter[number]! + 1;
      } else {
        counter[number] = 1;
      }
    }

    final List<int> ids =
        (counter.entries.toList()..sort((a, b) => a.value.compareTo(b.value)))
            .take(3)
            .map((entry) => entry.key)
            .toList();

    return ids.reduce((a, b) => a * b);
  }
}
