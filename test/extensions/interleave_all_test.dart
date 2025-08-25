import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('interleaveAll', () {
    test('Interleave equal lists', () {
      final list = [0, 1, 2];
      final others = [
        [3, 4, 5],
        [6, 7, 8],
      ];
      final result = list.interleaveAll(others);
      expect(result, orderedEquals(<int>[0, 3, 6, 1, 4, 7, 2, 5, 8]));
    });

    test('Interleave unequal lists', () {
      final list = [0, 1];
      final others = [
        [2, 3, 4],
        [5],
      ];
      final result = list.interleaveAll(others);
      expect(result, orderedEquals(<int>[0, 2, 5, 1, 3, 4]));
    });
  });
}
