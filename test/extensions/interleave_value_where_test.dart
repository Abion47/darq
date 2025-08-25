import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('interleaveValueWhere', () {
    test(
        'Interleave a list with a value when adjacent elements match condition',
        () {
      final list = [0, 0, 1, 0, 1, 0, 0, 0, 1];
      final result = list.interleaveValueWhere(5, (a, b) => a == b);
      expect(result, orderedEquals(<int>[0, 5, 0, 1, 0, 1, 0, 5, 0, 5, 0, 1]));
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
