import 'dart:io';

File inputFile(int day) =>
    File('inputs/day${day.toString().padLeft(2, '0')}.txt');
