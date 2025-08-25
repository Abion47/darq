import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('interleaveValue', () {
    test('Interleave a list with a value', () {
      final list = [0, 1, 2];
      final result = list.interleaveValue(5);
      expect(result, orderedEquals(<int>[0, 5, 1, 5, 2]));
    });

    test('Interleave short lists', () {
      final list = [0];
      final result = list.interleaveValue(5);
      expect(result, orderedEquals(<int>[0]));

      final list2 = [];
      final result2 = list2.interleaveValue(5);
      expect(result2, orderedEquals(<int>[]));
    });
  });
}
